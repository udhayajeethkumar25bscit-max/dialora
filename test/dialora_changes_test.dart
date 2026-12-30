import 'package:dialora/audio_service.dart';
import 'package:dialora/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const ttsChannel = MethodChannel('flutter_tts');
  late List<MethodCall> recordedCalls;

  setUp(() {
    recordedCalls = <MethodCall>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(ttsChannel, (MethodCall call) async {
          recordedCalls.add(call);
          switch (call.method) {
            case 'isLanguageAvailable':
            case 'speak':
            case 'pause':
            case 'stop':
            case 'awaitSpeakCompletion':
            case 'setVolume':
            case 'setPitch':
            case 'setLanguage':
            case 'setSpeechRate':
              return 1;
            default:
              return null;
          }
        });
  });

  tearDown(() async {
    await DialoraAudioService.instance.stop();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(ttsChannel, null);
  });

  test('DialoraAudioService resolves locales and speech rates accurately', () {
    expect(DialoraAudioService.localeForLanguage('Tamil'), 'en-IN');
    expect(DialoraAudioService.localeForLanguage('Bhojpuri'), 'en-IN');
    expect(DialoraAudioService.localeForLanguage('Konkani'), 'en-IN');
    expect(DialoraAudioService.localeForLanguage('Scots'), 'en-GB');

    expect(DialoraAudioService.speechRateFor(slowMode: false), 0.50);
    expect(DialoraAudioService.speechRateFor(slowMode: true), 0.36);
  });

  test(
    'DialoraAudioService supports play, pause, resume, switch, and stop',
    () async {
      final service = DialoraAudioService.instance;
      expect(service.state, DialoraPlaybackState.idle);

      // Play first sample
      await service.play(
        id: 'Kongu Tamil',
        text: 'Vaanga, nallaa irukkeengalaa?',
        language: 'Tamil',
        slowMode: false,
      );
      expect(service.activeId, 'Kongu Tamil');
      expect(service.stateFor('Kongu Tamil'), DialoraPlaybackState.playing);
      expect(
        recordedCalls.any(
          (c) =>
              c.method == 'speak' &&
              c.arguments == 'Vaanga, nallaa irukkeengalaa?',
        ),
        isTrue,
      );

      // Pause
      await service.pause();
      expect(service.stateFor('Kongu Tamil'), DialoraPlaybackState.paused);
      expect(recordedCalls.any((c) => c.method == 'pause'), isTrue);

      // Resume
      await service.resume();
      expect(service.stateFor('Kongu Tamil'), DialoraPlaybackState.playing);

      // Switch to second sample stops first and speaks second phrase
      recordedCalls.clear();
      await service.play(
        id: 'Bhojpuri',
        text: 'Pranaam, kaisan baa?',
        language: 'Bhojpuri',
        slowMode: true,
      );
      expect(service.activeId, 'Bhojpuri');
      expect(service.stateFor('Kongu Tamil'), DialoraPlaybackState.idle);
      expect(service.stateFor('Bhojpuri'), DialoraPlaybackState.playing);
      expect(recordedCalls.any((c) => c.method == 'stop'), isTrue);
      expect(
        recordedCalls.any(
          (c) => c.method == 'speak' && c.arguments == 'Pranaam, kaisan baa?',
        ),
        isTrue,
      );

      // Stop resets cleanly to idle
      await service.stop();
      expect(service.activeId, isNull);
      expect(service.state, DialoraPlaybackState.idle);
    },
  );

  testWidgets('DialoraApp renders custom in-app logo in AppBar', (
    tester,
  ) async {
    await tester.pumpWidget(const DialoraApp());
    expect(find.text('Dialora'), findsOneWidget);
    final imageFinder = find.byType(Image);
    expect(imageFinder, findsWidgets);
    final imageWidget = tester.widget<Image>(imageFinder.first);
    expect(
      (imageWidget.image as AssetImage).assetName,
      'assets/images/dialora_icon.png',
    );
  });
}
