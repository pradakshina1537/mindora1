import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mindora/data/heritage_topic_data.dart';
import 'package:mindora/providers/app_state.dart';
import 'package:mindora/screens/explore_screen.dart';
import 'package:mindora/screens/flashcards_screen.dart';
import 'package:mindora/screens/quiz_setup_screen.dart';
import 'package:mindora/screens/topic_detail_screen.dart';
import 'package:mindora/services/progress_storage_service.dart';
import 'package:mindora/theme/mindora_theme.dart';
import 'package:mindora/widgets/feedback_banner.dart';

void main() {
  group('Prompts 16-20 learning & quiz screens', () {
    late AppState appState;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final storage = await ProgressStorageService.init();
      appState = AppState(storage: storage);
      await appState.hydrate(autoGuestFallback: true);
    });

    testWidgets(
        'ExploreScreen filters by era, Saved/Studied pills, and launches flashcards',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: MindoraTheme.light,
          home: Scaffold(body: ExploreScreen(appState: appState)),
        ),
      );

      expect(find.text('Flashcards Deck Launcher'), findsOneWidget);
      expect(find.text('All Eras'), findsOneWidget);
      expect(find.text('BCE Antiquity'), findsOneWidget);

      await tester.ensureVisible(find.text('BCE Antiquity'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('BCE Antiquity'));
      await tester.pump();
      expect(appState.selectedEra, 'BCE Antiquity');

      await tester.ensureVisible(find.text('Reset'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Reset'));
      await tester.pump();
      expect(appState.selectedEra, isNull);
    });

    testWidgets(
        'TopicDetailScreen shows FactExampleTiles, bookmark, notes, and pinned bar',
        (tester) async {
      final topic = HeritageTopicData.topicById('script-rosetta')!;
      await tester.pumpWidget(
        MaterialApp(
          theme: MindoraTheme.light,
          home: TopicDetailScreen(appState: appState, topic: topic),
        ),
      );

      expect(find.byType(FactExampleTile), findsNWidgets(topic.facts.length));
      expect(find.text('Personal Study Notes'), findsOneWidget);
      expect(find.text('Mark Studied'), findsOneWidget);
      expect(find.text('Flashcards'), findsOneWidget);
      expect(find.text('Topic Quiz'), findsOneWidget);

      // Bookmark toggle in AppBar
      await tester.tap(find.byTooltip('Bookmark topic'));
      await tester.pump();
      expect(appState.isBookmarked(topic.id), isTrue);

      // Expand notes and save
      await tester.drag(find.byType(ListView), const Offset(0, -450));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Personal Study Notes'));
      await tester.pumpAndSettle();
      await tester.drag(find.byType(ListView), const Offset(0, -250));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byType(TextField),
        'Three scripts: Hieroglyphs, Demotic, Greek',
      );
      await tester.ensureVisible(find.text('Save Note'));
      await tester.tap(find.text('Save Note'));
      await tester.pump();
      expect(
        appState.noteForTopic(topic.id),
        'Three scripts: Hieroglyphs, Demotic, Greek',
      );

      // Mark studied from pinned bottom bar
      await tester.tap(find.text('Mark Studied'));
      await tester.pump();
      expect(appState.isStudied(topic.id), isTrue);
    });

    testWidgets(
        'FlashcardsScreen flips, repeats with Review Again, and awards +15 XP',
        (tester) async {
      final topic = HeritageTopicData.topicById('script-rosetta')!;
      final startingXp = appState.xp;

      await tester.pumpWidget(
        MaterialApp(
          theme: MindoraTheme.light,
          home: FlashcardsScreen(appState: appState, topics: [topic]),
        ),
      );

      expect(find.text('Mastery: 0 / 2 cards'), findsOneWidget);

      // Tap card to flip and reveal factText
      await tester.tap(find.text(topic.facts.first.title));
      await tester.pumpAndSettle();
      expect(find.textContaining('Example'), findsWidgets);

      // Review Again keeps card in queue
      await tester.tap(find.text('Review Again'));
      await tester.pump();
      expect(find.text('Mastery: 0 / 2 cards'), findsOneWidget);

      // Master both cards with Got It
      await tester.tap(find.text('Got It'));
      await tester.pump();
      expect(find.text('Mastery: 1 / 2 cards'), findsOneWidget);

      await tester.tap(find.text('Got It'));
      await tester.pumpAndSettle();

      expect(find.text('Deck Mastered!'), findsOneWidget);
      expect(find.text('+15 Bonus XP Awarded'), findsOneWidget);
      expect(appState.xp, startingXp + 15);
    });

    testWidgets(
        'QuizSetupScreen selects modes, tiers, 10/20/30 counts, and starts quiz',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: MindoraTheme.light,
          home: Scaffold(body: QuizSetupScreen(appState: appState)),
        ),
      );

      expect(find.text('Mixed (All)'), findsOneWidget);
      expect(find.text('Practice'), findsOneWidget);
      expect(find.textContaining('Timed'), findsOneWidget);
      expect(find.textContaining('Mistake Review'), findsOneWidget);
      expect(find.text('Start Quiz (10 Questions)'), findsOneWidget);

      await tester.drag(find.byType(ListView), const Offset(0, -350));
      await tester.pumpAndSettle();
      await tester.tap(find.text('20'));
      await tester.pump();
      expect(find.text('Start Quiz (20 Questions)'), findsOneWidget);

      await tester.ensureVisible(find.text('Hard'));
      await tester.tap(find.text('Hard'));
      await tester.pump();
      expect(find.byType(Slider), findsOneWidget);

      await tester.tap(find.textContaining('Start Quiz'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Question 1 of'), findsOneWidget);
    });

    testWidgets(
        'FeedbackBanner renders correct, incorrect, and timedOut in light & dark themes',
        (tester) async {
      for (final theme in [MindoraTheme.light, MindoraTheme.dark]) {
        await tester.pumpWidget(
          MaterialApp(
            theme: theme,
            home: const Scaffold(
              body: Column(
                children: [
                  FeedbackBanner(
                    status: FeedbackBannerStatus.correct,
                    explanation: 'Well done!',
                  ),
                  FeedbackBanner(
                    status: FeedbackBannerStatus.incorrect,
                    correctAnswer: 'Pozzolana',
                    explanation: 'Volcanic ash sealed aqueducts.',
                  ),
                  FeedbackBanner(
                    status: FeedbackBannerStatus.timedOut,
                    correctAnswer: '72',
                    explanation: '72 stupas crown Borobudur.',
                  ),
                ],
              ),
            ),
          ),
        );

        expect(find.text('Correct Answer'), findsOneWidget);
        expect(find.text('Incorrect Answer'), findsOneWidget);
        expect(find.text('Time Expired'), findsOneWidget);
        expect(find.textContaining('Pozzolana'), findsOneWidget);
        expect(find.textContaining('72 stupas crown Borobudur.'), findsOneWidget);
      }
    });
  });
}
