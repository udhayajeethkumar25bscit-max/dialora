import 'package:dialora/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const ttsChannel = MethodChannel('flutter_tts');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(ttsChannel, (MethodCall call) async {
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

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(ttsChannel, null);
  });

  testWidgets('Dialora homepage renders core sections, nav bar, and search', (
    tester,
  ) async {
    await tester.pumpWidget(const DialoraApp());

    expect(find.text('Dialora'), findsOneWidget);
    expect(find.text('Regional Dialect Map'), findsOneWidget);
    expect(find.text('4 Regions'), findsOneWidget);
    expect(find.text('Search Map'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);
    expect(find.text('Activities'), findsOneWidget);
    expect(find.text('My Record'), findsOneWidget);

    expect(find.text('Explore by Region'), findsOneWidget);
    expect(find.text('North'), findsOneWidget);
    expect(find.text('South'), findsOneWidget);
    expect(find.text('East'), findsOneWidget);
    expect(find.text('West'), findsOneWidget);
    expect(find.text('Northeast'), findsOneWidget);

    expect(find.byType(TextField), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Tamil Nadu');
    await tester.pumpAndSettle();

    expect(find.text('Kongu Tamil'), findsOneWidget);
    expect(find.text('Bhojpuri'), findsNothing);
    expect(find.text('1 result found'), findsOneWidget);

    await tester.tap(find.text('Kongu Tamil'));
    await tester.pumpAndSettle();
    expect(find.text('Audio Pronunciation'), findsOneWidget);
    expect(find.text('Description'), findsOneWidget);
    expect(find.text('Key Characteristics'), findsOneWidget);
    expect(find.text('Common Words'), findsOneWidget);
    expect(find.text('Save Dialect'), findsOneWidget);
    await tester.tap(find.text('Save Dialect'));
    await tester.pumpAndSettle();
    expect(find.text('Saved'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.text('Common Words'), findsOneWidget);
    expect(find.text('Vaanga'), findsOneWidget);
    expect(find.text('Same Phrase, Three Regions'), findsOneWidget);
    expect(find.text('"How are you?"'), findsOneWidget);
    expect(find.text('Did You Know?'), findsOneWidget);
    expect(find.text('Over 19,500 Spoken Tongues'), findsOneWidget);
    expect(find.text('How Dialects Evolved'), findsOneWidget);
    expect(find.text('Sangam Roots'), findsOneWidget);
    expect(find.text('Regional Cultural Galleries'), findsOneWidget);
    expect(find.text('Clothing'), findsOneWidget);
    expect(find.text('Festivals'), findsOneWidget);
    expect(find.text('Foods'), findsOneWidget);
    expect(find.text('Symbols'), findsOneWidget);
    expect(find.text('Regional Stories & Folklore'), findsOneWidget);
    expect(find.text('The Banyan Tree’s Shade'), findsOneWidget);
    expect(find.text('Understanding Dialect Features'), findsOneWidget);
    expect(find.text('Tone & Intonation'), findsOneWidget);
    expect(find.text('Pronunciation'), findsOneWidget);
    expect(find.text('Vocabulary & Idioms'), findsOneWidget);

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    expect(find.text('Dialect Archive'), findsOneWidget);
    expect(find.text('India Regional Dialect Map'), findsOneWidget);
    expect(find.text('Dravidian'), findsWidgets);
    expect(find.text('Indo-Aryan'), findsWidgets);

    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();
    expect(find.text('Listen & Learn'), findsOneWidget);
    expect(find.text('Listening Progress'), findsOneWidget);
    expect(find.text('Play'), findsWidgets);

    await tester.ensureVisible(find.text('Play').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Play').first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Pause'), findsOneWidget);
    await tester.ensureVisible(find.text('Pause'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pause'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Resume'), findsOneWidget);
    await tester.ensureVisible(find.byTooltip('Stop'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Stop'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Play'), findsWidgets);

    await tester.tap(find.text('Activities'));
    await tester.pumpAndSettle();
    expect(find.text('Interactive Flashcards'), findsOneWidget);
    expect(find.text('Tap to reveal meaning'), findsOneWidget);
    await tester.tap(find.text('Tap to reveal meaning'));
    await tester.pumpAndSettle();
    expect(find.text('ENGLISH MEANING'), findsOneWidget);

    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Dialect & Region Quiz'), findsOneWidget);
    expect(find.text('Question 1 of 5'), findsOneWidget);

    await tester.tap(find.text('Match Words'));
    await tester.pumpAndSettle();
    expect(find.text('Match Words & Meanings'), findsOneWidget);
    expect(find.text('Regional Words'), findsOneWidget);
    expect(find.text('English Meanings'), findsOneWidget);

    await tester.tap(find.text('My Record'));
    await tester.pumpAndSettle();
    expect(find.text('Overall Learning Progress'), findsOneWidget);
    expect(find.text('View Results Summary'), findsOneWidget);
    expect(find.text('Saved Dialects'), findsOneWidget);
    expect(find.text('Completed Activities'), findsOneWidget);
    expect(find.text('Quiz Scores'), findsOneWidget);
    expect(find.text('Topic Completion'), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsWidgets);

    await tester.tap(find.text('View Results Summary'));
    await tester.pumpAndSettle();
    expect(find.text('Results Summary'), findsOneWidget);
    expect(find.text('Quiz Score Breakdown'), findsOneWidget);
    expect(find.text('Learning Record'), findsOneWidget);
  });

  testWidgets('Dialora adapts cleanly on desktop and mobile widths', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(1280, 800);
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const DialoraApp());
    expect(find.text('Dialora'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);

    tester.view.physicalSize = const Size(390, 844);
    await tester.pumpAndSettle();
    expect(find.text('Dialora'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
  });
}
