import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mindora/models/profile_models.dart';
import 'package:mindora/models/quiz_models.dart';
import 'package:mindora/services/progress_storage_service.dart';
import 'package:mindora/services/quiz_engine.dart';

void main() {
  group('ProgressStorageService', () {
    late ProgressStorageService storage;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      storage = await ProgressStorageService.init();
    });

    test('persists profiles, active user id, theme, and timer seconds',
        () async {
      final profile = LearnerProfile.create(
        id: 'u-aria',
        displayName: 'Aria',
        avatarId: 'astronomer',
        pin: '1984',
      );
      await storage.upsertProfile(profile);
      await storage.setActiveUserId(profile.id);
      await storage.setThemeModeName('dark');
      await storage.setTimerSeconds(120);

      expect(storage.loadProfiles(), hasLength(1));
      expect(storage.getActiveUserId(), 'u-aria');
      expect(storage.getThemeModeName(), 'dark');
      expect(storage.getTimerSeconds(), 120);

      await storage.deleteProfile('u-aria');
      expect(storage.loadProfiles(), isEmpty);
      expect(storage.getActiveUserId(), isNull);
    });

    test('persists bookmarks, studied topics, and personal topic notes',
        () async {
      const uid = 'u-1';
      expect(await storage.toggleBookmark(uid, 'arch-stepwells'), isTrue);
      expect(storage.loadBookmarks(uid), {'arch-stepwells'});
      expect(await storage.toggleBookmark(uid, 'arch-stepwells'), isFalse);
      expect(storage.loadBookmarks(uid), isEmpty);

      await storage.markTopicStudied(uid, 'script-rosetta');
      expect(storage.loadStudiedTopicIds(uid), {'script-rosetta'});

      await storage.saveTopicNote(uid, 'script-rosetta', 'Cartouche = royal name');
      expect(storage.getTopicNote(uid, 'script-rosetta'), 'Cartouche = royal name');

      await storage.saveTopicNote(uid, 'script-rosetta', '   ');
      expect(storage.getTopicNote(uid, 'script-rosetta'), isEmpty);
    });

    test('persists quiz attempts, mistakes, XP, and learning streaks', () async {
      const uid = 'u-2';
      final profile = LearnerProfile.guest(id: uid);
      await storage.upsertProfile(profile);
      await storage.setActiveUserId(uid);

      const engine = QuizEngine();
      final questions = engine.filterQuestions(
        categoryId: 'cat-architecture',
        limit: 2,
      );
      final wrongIdx =
          (questions[1].correctOptionIndex + 1) % questions[1].options.length;
      final result = engine.evaluateAttempt(
        attemptId: 'att-1',
        learnerId: uid,
        categoryId: 'cat-architecture',
        mode: QuizMode.practice,
        difficulty: QuizDifficulty.easy,
        questions: questions,
        answersByQuestionId: {
          questions[0].id: questions[0].correctOptionIndex,
          questions[1].id: wrongIdx,
        },
        completedAt: DateTime.utc(2026, 12, 31, 8, 0),
      );

      await storage.applyQuizResult(uid, result, questions: questions);

      expect(storage.loadQuizAttempts(uid), hasLength(1));
      expect(storage.getUnresolvedMistakeIds(uid), {questions[1].id});
      expect(storage.getXp(uid), result.xpEarned);
      expect(storage.loadStreak(uid).currentDays, 1);

      await storage.resolveMistake(uid, questions[1].id);
      expect(storage.getUnresolvedMistakeIds(uid), isEmpty);
    });
  });
}
