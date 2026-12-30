import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';

enum DialoraPlaybackState { idle, loading, playing, paused, error }

/// Centralized audio pronunciation service for Dialora.
///
/// Uses the device's native Text-to-Speech engine via `flutter_tts` to speak
/// each dialect's exact greeting/phrase offline with play, pause, stop,
/// loading, completion, and speed control support.
class DialoraAudioService extends ChangeNotifier {
  DialoraAudioService({FlutterTts? tts}) : _tts = tts;

  static final DialoraAudioService instance = DialoraAudioService();

  FlutterTts? _tts;
  bool _initialized = false;
  bool _initFailed = false;
  int _sessionToken = 0;

  String? _activeId;
  String? _activeText;
  String? _activeLanguage;
  bool _activeSlowMode = false;
  DialoraPlaybackState _state = DialoraPlaybackState.idle;
  String? _errorMessage;
  bool _isSpeakingChunk = false;

  String? get activeId => _activeId;
  DialoraPlaybackState get state => _state;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _state == DialoraPlaybackState.loading;
  bool get isPlaying => _state == DialoraPlaybackState.playing;
  bool get isPaused => _state == DialoraPlaybackState.paused;

  DialoraPlaybackState stateFor(String id) {
    if (_activeId != id) return DialoraPlaybackState.idle;
    return _state;
  }

  /// Resolves the best TTS locale for Dialora's Romanized dialect phrases.
  static String localeForLanguage(String language) {
    switch (language.toLowerCase()) {
      case 'scots':
        return 'en-GB';
      case 'tamil':
      case 'bhojpuri':
      case 'konkani':
      case 'awadhi':
      case 'bengali':
      case 'marathi':
      case 'assamese':
      default:
        return 'en-IN';
    }
  }

  /// Converts Dialora's 1x / 0.75x toggle to `flutter_tts` speech rate.
  static double speechRateFor({required bool slowMode}) {
    // On Android/iOS, 0.50 is natural conversational speed for flutter_tts.
    return slowMode ? 0.36 : 0.50;
  }

  Future<bool> _ensureInitialized() async {
    if (_initialized) return true;
    if (_initFailed) return false;

    try {
      final tts = _tts ?? FlutterTts();
      _tts = tts;

      await tts.awaitSpeakCompletion(false);
      await tts.setVolume(1.0);
      await tts.setPitch(1.0);

      tts.setStartHandler(() {
        _isSpeakingChunk = true;
        if (_activeId != null && _state != DialoraPlaybackState.playing) {
          _state = DialoraPlaybackState.playing;
          _errorMessage = null;
          notifyListeners();
        }
      });

      tts.setCompletionHandler(() {
        _isSpeakingChunk = false;
        if (_state == DialoraPlaybackState.playing ||
            _state == DialoraPlaybackState.loading) {
          _state = DialoraPlaybackState.idle;
          _activeId = null;
          _errorMessage = null;
          notifyListeners();
        }
      });

      tts.setPauseHandler(() {
        if (_state == DialoraPlaybackState.playing ||
            _state == DialoraPlaybackState.loading) {
          _state = DialoraPlaybackState.paused;
          notifyListeners();
        }
      });

      tts.setContinueHandler(() {
        if (_activeId != null) {
          _state = DialoraPlaybackState.playing;
          _errorMessage = null;
          notifyListeners();
        }
      });

      tts.setCancelHandler(() {
        _isSpeakingChunk = false;
        if (_state != DialoraPlaybackState.paused &&
            _state != DialoraPlaybackState.loading) {
          _state = DialoraPlaybackState.idle;
          _activeId = null;
          notifyListeners();
        }
      });

      tts.setErrorHandler((msg) {
        _isSpeakingChunk = false;
        _state = DialoraPlaybackState.error;
        _errorMessage = msg?.toString() ?? 'Unable to play audio on this device.';
        notifyListeners();
      });

      _initialized = true;
      return true;
    } on MissingPluginException {
      // Expected in headless unit/widget test environments.
      _initFailed = true;
      return false;
    } catch (e) {
      _errorMessage = 'Audio engine failed to initialize: $e';
      _state = DialoraPlaybackState.error;
      notifyListeners();
      return false;
    }
  }

  Future<void> _applyLanguage(String language) async {
    final tts = _tts;
    if (tts == null) return;

    final preferred = localeForLanguage(language);
    try {
      final result = await tts.isLanguageAvailable(preferred);
      final available = result == true || result == 1;
      if (available) {
        await tts.setLanguage(preferred);
      } else {
        await tts.setLanguage('en-US');
      }
    } catch (_) {
      try {
        await tts.setLanguage('en-US');
      } catch (_) {
        // Ignore if locale switching is unsupported on the host platform.
      }
    }
  }

  /// Starts playing audio for the given dialect sample [id].
  ///
  /// If the same [id] is paused, it resumes playback. If another sample is
  /// currently playing, it stops that sample first so only one plays at a time.
  Future<void> play({
    required String id,
    required String text,
    required String language,
    bool slowMode = false,
  }) async {
    final currentToken = ++_sessionToken;

    // Cleanly stop any previous active item first.
    if (_activeId != null && _activeId != id) {
      await _safeStop();
    }

    _activeId = id;
    _activeText = text;
    _activeLanguage = language;
    _activeSlowMode = slowMode;
    _errorMessage = null;
    _state = DialoraPlaybackState.loading;
    notifyListeners();

    final ready = await _ensureInitialized();
    if (currentToken != _sessionToken) return;

    if (!ready || _tts == null) {
      // Graceful fallback for environments without native TTS plugin (e.g., widget tests).
      _state = DialoraPlaybackState.playing;
      notifyListeners();
      return;
    }

    try {
      await _applyLanguage(language);
      if (currentToken != _sessionToken) return;

      await _tts!.setSpeechRate(speechRateFor(slowMode: slowMode));
      if (currentToken != _sessionToken) return;

      final result = await _tts!.speak(text);
      if (currentToken != _sessionToken) return;

      // On platforms where onStart fires slightly later or returns 1 on success,
      // ensure the UI reflects the playing state immediately without getting stuck loading.
      if (result == 1 || _isSpeakingChunk) {
        _state = DialoraPlaybackState.playing;
        notifyListeners();
      } else if (_state == DialoraPlaybackState.loading) {
        // Some Android devices return 0/null on async queue; move to playing once accepted.
        _state = DialoraPlaybackState.playing;
        notifyListeners();
      }
    } on MissingPluginException {
      if (currentToken != _sessionToken) return;
      _state = DialoraPlaybackState.playing;
      notifyListeners();
    } on PlatformException catch (e) {
      if (currentToken != _sessionToken) return;
      _state = DialoraPlaybackState.error;
      _errorMessage = e.message ?? 'Audio playback error.';
      notifyListeners();
    } catch (e) {
      if (currentToken != _sessionToken) return;
      _state = DialoraPlaybackState.error;
      _errorMessage = 'Could not play audio: $e';
      notifyListeners();
    }
  }

  /// Pauses the currently playing audio item.
  Future<void> pause() async {
    if (_activeId == null) return;
    ++_sessionToken;

    final tts = _tts;
    if (tts != null && _initialized) {
      try {
        final res = await tts.pause();
        // If pause isn't supported on an older Android engine, stop cleanly
        // while keeping the item in paused state so tapping Play restarts it.
        if (res != 1) {
          await _safeStop();
        }
      } catch (_) {
        await _safeStop();
      }
    }

    _isSpeakingChunk = false;
    _state = DialoraPlaybackState.paused;
    notifyListeners();
  }

  /// Resumes the currently paused item, or replays it cleanly if the engine stopped.
  Future<void> resume() async {
    final id = _activeId;
    final text = _activeText;
    final language = _activeLanguage;
    if (id == null || text == null || language == null) return;

    await play(
      id: id,
      text: text,
      language: language,
      slowMode: _activeSlowMode,
    );
  }

  /// Stops playback completely and resets state to idle.
  Future<void> stop() async {
    ++_sessionToken;
    await _safeStop();
    _isSpeakingChunk = false;
    _activeId = null;
    _errorMessage = null;
    _state = DialoraPlaybackState.idle;
    notifyListeners();
  }

  Future<void> _safeStop() async {
    final tts = _tts;
    if (tts == null || !_initialized) return;
    try {
      await tts.stop();
    } catch (_) {
      // Ignore stop failures during teardown/switching.
    }
  }

  /// Convenience toggle: idle/error -> play, playing -> pause, paused -> resume.
  Future<void> togglePlayPause({
    required String id,
    required String text,
    required String language,
    bool slowMode = false,
  }) async {
    final current = stateFor(id);
    switch (current) {
      case DialoraPlaybackState.playing:
        await pause();
        break;
      case DialoraPlaybackState.paused:
        if (_activeSlowMode != slowMode) {
          await play(
            id: id,
            text: text,
            language: language,
            slowMode: slowMode,
          );
        } else {
          await resume();
        }
        break;
      case DialoraPlaybackState.loading:
        await stop();
        break;
      case DialoraPlaybackState.idle:
      case DialoraPlaybackState.error:
        await play(
          id: id,
          text: text,
          language: language,
          slowMode: slowMode,
        );
        break;
    }
  }
}
