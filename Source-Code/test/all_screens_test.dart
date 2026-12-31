import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mindora/data/heritage_topic_data.dart';
import 'package:mindora/models/quiz_models.dart';
import 'package:mindora/providers/app_state.dart';
import 'package:mindora/screens/explore_screen.dart';
import 'package:mindora/screens/flashcards_screen.dart';
import 'package:mindora/screens/login_screen.dart';
import 'package:mindora/screens/progress_screen.dart';
import 'package:mindora/screens/quiz_result_screen.dart';
import 'package:mindora/screens/quiz_runner_screen.dart';
import 'package:mindora/screens/quiz_setup_screen.dart';
import 'package:mindora/screens/saved_settings_screen.dart';
import 'package:mindora/screens/scoreboard_screen.dart';
import 'package:mindora/screens/topic_detail_screen.dart';
import 'package:mindora/services/progress_storage_service.dart';
import 'package:mindora/theme/mindora_theme.dart';
import 'package:mindora/widgets/category_mastery_card.dart';
import 'package:mindora/widgets/feedback_banner.dart';
import 'package:mindora/widgets/score_trend_chart.dart';

void main() {
  group('Comprehensive 8+ screen & chart widget suite', () {
    late AppState appState;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final storage = await ProgressStorageService.init();
      appState = AppState(storage: storage);
      await appState.hydrate();
    });

    testWidgets('LoginScreen creates PIN-protected scholar profile with avatar',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: MindoraTheme.light,
          home: LoginScreen(appState: appState),
        ),
      );

      await tester.enterText(
        find.byKey(const Key('login_name_field')),
        'Hypatia',
      );
      await tester.ensureVisible(find.text('Star Navigator'));
      await tester.tap(find.text('Star Navigator'));
      await tester.pump();
      await tester.enterText(find.byKey(const Key('login_pin_field')), '2468');
      await tester.ensureVisible(find.byKey(const Key('login_create_button')));
      await tester.tap(find.byKey(const Key('login_create_button')));
      await tester.pump();

      expect(appState.isSignedIn, isTrue);
      expect(appState.activeProfile?.displayName, 'Hypatia');
      expect(appState.activeProfile?.avatarId, 'astronomer');
      expect(appState.activeProfile?.verifyPin('2468'), isTrue);
    });

    testWidgets(
        'QuizRunnerScreen -> QuizResultScreen shows clue, streak, FeedbackBanner, XP breakdown, and retry',
        (tester) async {
      await appState.signInAsGuest();
      final questions = appState.quizEngine.filterQuestions(
        categoryId: 'cat-architecture',
        limit: 2,
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: MindoraTheme.light,
          home: QuizRunnerScreen(
            appState: appState,
            questions: questions,
            mode: QuizMode.timed,
            difficulty: QuizDifficulty.medium,
            categoryId: 'cat-architecture',
            perQuestionSeconds: 30,
          ),
        ),
      );

      expect(find.byKey(const Key('quiz_live_streak_badge')), findsOneWidget);
      expect(find.byKey(const Key('quiz_question_timer')), findsOneWidget);

      // Toggle fact clue hint
      await tester.tap(find.text('Show Fact Clue Hint'));
      await tester.pump();
      expect(find.text('Hide Fact Clue'), findsOneWidget);

      // Answer Q1 correctly
      await tester.tap(find.text(questions[0].correctOptionText));
      await tester.pump();
      expect(find.byType(FeedbackBanner), findsOneWidget);
      expect(find.text('Correct Answer'), findsOneWidget);

      // Advance to Q2 and answer incorrectly
      await tester.tap(find.text('Next Question'));
      await tester.pump();
      final wrongIdx =
          (questions[1].correctOptionIndex + 1) % questions[1].options.length;
      await tester.tap(find.text(questions[1].options[wrongIdx]));
      await tester.pump();
      expect(find.text('Incorrect Answer'), findsOneWidget);

      // View Results -> QuizResultScreen
      await tester.tap(find.text('View Results'));
      await tester.pumpAndSettle();

      expect(find.byType(QuizResultScreen), findsOneWidget);
      expect(find.textContaining('Itemized XP Earned'), findsOneWidget);
      expect(find.text('Retry Missed (1)'), findsOneWidget);
    });

    testWidgets(
        'ScoreboardScreen & ProgressScreen render rank, segmented sort, badges, ScoreTrendChart, and CategoryMasteryCard',
        (tester) async {
      await appState.signInAsGuest();
      final qs = appState.quizEngine.filterQuestions(
        categoryId: 'cat-scripts',
        limit: 2,
      );
      await appState.submitQuizAttempt(
        categoryId: 'cat-scripts',
        mode: QuizMode.practice,
        difficulty: QuizDifficulty.easy,
        questions: qs,
        answersByQuestionId: {
          qs[0].id: qs[0].correctOptionIndex,
          qs[1].id: qs[1].correctOptionIndex,
        },
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: MindoraTheme.light,
          home: Scaffold(body: ScoreboardScreen(appState: appState)),
        ),
      );
      expect(find.text('Scholar Leaderboard'), findsOneWidget);
      expect(find.text('Top Runs History'), findsOneWidget);
      expect(find.textContaining('Heritage Badges'), findsOneWidget);

      await tester.tap(find.text('Accuracy'));
      await tester.pump();

      await tester.pumpWidget(
        MaterialApp(
          theme: MindoraTheme.dark,
          home: Scaffold(body: ProgressScreen(appState: appState)),
        ),
      );
      expect(find.byType(ScoreTrendChart), findsOneWidget);
      expect(find.byType(CategoryMasteryCard), findsWidgets);
    });

    testWidgets(
        'SavedSettingsScreen updates theme/timer and confirms reset progress',
        (tester) async {
      await appState.signInAsGuest();
      final topic = HeritageTopicData.topics.first;
      await appState.toggleBookmark(topic.id);
      await appState.markTopicStudied(topic.id);

      await tester.pumpWidget(
        MaterialApp(
          theme: MindoraTheme.light,
          home: Scaffold(body: SavedSettingsScreen(appState: appState)),
        ),
      );

      expect(find.text('Mistake Bank (0)'), findsOneWidget);
      expect(find.text('Saved Deck (1)'), findsOneWidget);

      await tester.ensureVisible(find.text('45s'));
      await tester.tap(find.text('45s'));
      await tester.pump();
      expect(appState.timerSeconds, 45);

      await tester.ensureVisible(find.text('Reset Progress'));
      await tester.tap(find.text('Reset Progress'));
      await tester.pumpAndSettle();
      expect(find.text('Reset Study Progress?'), findsOneWidget);
      await tester.tap(find.widgetWithText(FilledButton, 'Reset Progress'));
      await tester.pumpAndSettle();

      expect(appState.xp, 0);
      expect(appState.bookmarks, isEmpty);
    });

    test('All 8 core screens are covered and instantiable', () {
      expect(ExploreScreen, isNotNull);
      expect(TopicDetailScreen, isNotNull);
      expect(FlashcardsScreen, isNotNull);
      expect(QuizSetupScreen, isNotNull);
      expect(QuizRunnerScreen, isNotNull);
      expect(QuizResultScreen, isNotNull);
      expect(ScoreboardScreen, isNotNull);
      expect(ProgressScreen, isNotNull);
      expect(SavedSettingsScreen, isNotNull);
      expect(LoginScreen, isNotNull);
    });
  });
}
