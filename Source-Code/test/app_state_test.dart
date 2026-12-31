import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mindora/data/heritage_topic_data.dart';
import 'package:mindora/models/quiz_models.dart';
import 'package:mindora/providers/app_state.dart';
import 'package:mindora/services/progress_storage_service.dart';

void main() {
  group('AppState hydration, auth, filtering, mastery & leaderboard', () {
    late ProgressStorageService storage;
    late AppState state;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      storage = await ProgressStorageService.init();
      state = AppState(storage: storage);
      await state.hydrate();
    });

    test('supports PIN-protected profiles, guest sign-in, and hydration',
        () async {
      final profile = await state.createProfile(
        displayName: 'Athena',
        avatarId: 'philosopher',
        pin: '4321',
      );
      expect(state.isSignedIn, isTrue);
      expect(state.activeProfile?.displayName, 'Athena');

      await state.signOut();
      expect(state.isSignedIn, isFalse);

      expect(await state.signInWithProfile(profile.id, pin: '0000'), isFalse);
      expect(state.authError, isNotNull);

      expect(await state.signInWithProfile(profile.id, pin: '4321'), isTrue);
      expect(state.authError, isNull);
      expect(state.activeProfile?.id, profile.id);

      await state.signInAsGuest();
      expect(state.isGuestSession, isTrue);

      await state.setThemeMode(ThemeMode.dark);
      await state.setTimerSeconds(75);

      final rehydrated = AppState(storage: storage);
      await rehydrated.hydrate();
      expect(rehydrated.isGuestSession, isTrue);
      expect(rehydrated.themeMode, ThemeMode.dark);
      expect(rehydrated.timerSeconds, 75);
    });

    test('live filters topics across nested LearningFact fields', () {
      // "Champollion" appears inside LearningFact text/example under Rosetta Stone
      state.setSearchQuery('Champollion');
      expect(state.filteredTopics.any((t) => t.id == 'script-rosetta'), isTrue);
      expect(state.filteredFacts, isNotEmpty);

      state.setSelectedCategory('cat-architecture');
      expect(state.filteredTopics, isEmpty);

      state.clearFilters();
      expect(state.filteredTopics.length, HeritageTopicData.topics.length);
    });

    test('computes per-category mastery, attempt deltas, and streak shields',
        () async {
      await state.signInAsGuest();
      final archTopics = HeritageTopicData.topicsForCategory('cat-architecture');
      final day1 = DateTime.utc(2026, 12, 1, 9, 0);
      await state.markTopicStudied(archTopics[0].id, at: day1);
      await state.markTopicStudied(archTopics[1].id, at: day1);
      await state.markTopicStudied(archTopics[2].id, at: day1);

      // 3/6 topics studied without quizzes -> 25.0%
      expect(state.masteryForCategory('cat-architecture'), closeTo(25.0, 0.01));

      final qPool = state.quizEngine.filterQuestions(
        categoryId: 'cat-architecture',
        limit: 2,
      );

      // Attempt 1: 1/2 correct (50%)
      await state.submitQuizAttempt(
        categoryId: 'cat-architecture',
        mode: QuizMode.practice,
        difficulty: QuizDifficulty.easy,
        questions: qPool,
        answersByQuestionId: {
          qPool[0].id: qPool[0].correctOptionIndex,
          qPool[1].id: (qPool[1].correctOptionIndex + 1) % qPool[1].options.length,
        },
        completedAt: DateTime.utc(2026, 12, 1, 9, 0),
      );

      // Attempt 2: 2/2 correct (100%)
      await state.submitQuizAttempt(
        categoryId: 'cat-architecture',
        mode: QuizMode.practice,
        difficulty: QuizDifficulty.easy,
        questions: qPool,
        answersByQuestionId: {
          qPool[0].id: qPool[0].correctOptionIndex,
          qPool[1].id: qPool[1].correctOptionIndex,
        },
        completedAt: DateTime.utc(2026, 12, 3, 9, 0), // 1 missed day protected by shield!
      );

      // Average quiz accuracy = 75% (37.5 mastery) + 50% studied (25.0 mastery) = 62.5%
      expect(state.masteryForCategory('cat-architecture'), closeTo(62.5, 0.01));
      expect(state.categoryMasteryPercentages['cat-architecture'], closeTo(62.5, 0.01));

      final delta = state.latestAttemptDelta();
      expect(delta, isNotNull);
      expect(delta!.accuracyDeltaPercent, closeTo(50.0, 0.01));
      expect(delta.isImproved, isTrue);

      // Missed Dec 2 was protected by initial streak shield
      expect(state.streak.currentDays, 2);
      expect(state.wasStreakShieldUsed, isTrue);
      expect(state.streakShields, 0);

      await state.grantStreakShield();
      expect(state.hasStreakShield, isTrue);
      expect(state.streakShields, 1);
    });

    test('provides offline benchmark leaderboard sortable by xp, accuracy, quizzes',
        () async {
      await state.createProfile(displayName: 'New Scholar', avatarId: 'scribe');

      final byXp = state.getLeaderboard(sortBy: LeaderboardSort.xp);
      expect(byXp.length, 6); // 5 benchmark scholars + 1 local profile
      expect(byXp.first.displayName, 'Hypatia of Alexandria');
      for (var i = 0; i < byXp.length - 1; i++) {
        expect(byXp[i].score, greaterThanOrEqualTo(byXp[i + 1].score));
      }

      final byAccuracy = state.getLeaderboard(sortBy: LeaderboardSort.accuracy);
      for (var i = 0; i < byAccuracy.length - 1; i++) {
        expect(
          byAccuracy[i].accuracyPercent,
          greaterThanOrEqualTo(byAccuracy[i + 1].accuracyPercent),
        );
      }

      final byQuizzes = state.getLeaderboard(sortBy: LeaderboardSort.quizzes);
      for (var i = 0; i < byQuizzes.length - 1; i++) {
        expect(
          byQuizzes[i].quizzesCompleted,
          greaterThanOrEqualTo(byQuizzes[i + 1].quizzesCompleted),
        );
      }
    });
  });
}
