import 'dart:math';

import 'package:flutter_test/flutter_test.dart';

import 'package:mindora/models/quiz_models.dart';
import 'package:mindora/services/quiz_engine.dart';

void main() {
  group('QuizEngine', () {
    const engine = QuizEngine();

    test('filters by category, difficulty, type, and mistake bank IDs', () {
      final archMediumMcq = engine.filterQuestions(
        categoryId: 'cat-architecture',
        difficulty: QuizDifficulty.medium,
        type: QuizQuestionType.multipleChoice,
      );
      expect(archMediumMcq, isNotEmpty);
      expect(
        archMediumMcq.every(
          (q) =>
              q.categoryId == 'cat-architecture' &&
              q.difficulty == QuizDifficulty.medium &&
              q.type == QuizQuestionType.multipleChoice,
        ),
        isTrue,
      );

      final mistakePool = engine.filterQuestions(
        mode: QuizMode.mistakeReview,
        mistakeBankIds: const ['q-arch-1', 'q-script-3'],
      );
      expect(mistakePool.map((q) => q.id).toSet(), {'q-arch-1', 'q-script-3'});

      final shuffledLimited = engine.filterQuestions(
        shuffle: true,
        limit: 5,
        random: Random(42),
      );
      expect(shuffledLimited.length, 5);
    });

    test('computes weighted scores, answer streaks, and XP rewards', () {
      expect(engine.updateAnswerStreak(2, isCorrect: true), 3);
      expect(engine.updateAnswerStreak(3, isCorrect: false), 0);

      final easyPractice = engine.computeQuestionScore(
        difficulty: QuizDifficulty.easy,
        mode: QuizMode.practice,
        answerStreakAfterAnswer: 1,
        isCorrect: true,
      );
      final hardTimedStreak = engine.computeQuestionScore(
        difficulty: QuizDifficulty.hard,
        mode: QuizMode.timed,
        answerStreakAfterAnswer: 4,
        isCorrect: true,
      );
      expect(easyPractice, 10);
      expect(hardTimedStreak, greaterThan(easyPractice));

      final sample = engine.filterQuestions(
        categoryId: 'cat-scripts',
        limit: 3,
      );
      final answers = <String, int>{
        sample[0].id: sample[0].correctOptionIndex,
        sample[1].id: (sample[1].correctOptionIndex + 1) % sample[1].options.length,
        sample[2].id: sample[2].correctOptionIndex,
      };

      final result = engine.evaluateAttempt(
        attemptId: 'att-test-1',
        learnerId: 'learner-1',
        categoryId: 'cat-scripts',
        mode: QuizMode.timed,
        difficulty: QuizDifficulty.medium,
        questions: sample,
        answersByQuestionId: answers,
        durationSeconds: 42,
        timeLimitSeconds: 60,
      );

      expect(result.attempt.totalQuestions, 3);
      expect(result.attempt.correctAnswers, 2);
      expect(result.attempt.mistakenQuestionIds, [sample[1].id]);
      expect(result.resolvedQuestionIds, [sample[0].id, sample[2].id]);
      expect(result.maxAnswerStreak, 1);
      expect(result.attempt.scorePoints, greaterThan(0));
      expect(result.xpEarned, greaterThan(result.attempt.scorePoints ~/ 2));
    });

    test('formats durations cleanly across seconds, minutes, and hours', () {
      expect(engine.formatDuration(-5), '00:00');
      expect(engine.formatDuration(0), '00:00');
      expect(engine.formatDuration(65), '01:05');
      expect(engine.formatDuration(3661), '01:01:01');
    });
  });
}
