import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import 'package:mindora/models/quiz_models.dart';

void main() {
  group('QuizQuestion & QuizAttempt models', () {
    test('supports easy/medium/hard difficulties and multipleChoice/trueFalse', () {
      const mcq = QuizQuestion(
        id: 'q-arch-1',
        topicId: 'topic-aqueducts',
        categoryId: 'cat-architecture',
        prompt: 'Which structural form allowed Roman aqueducts to span valleys?',
        type: QuizQuestionType.multipleChoice,
        difficulty: QuizDifficulty.medium,
        options: [
          'Semicircular stone arches',
          'Suspension cables',
          'Cantilevered iron trusses',
          'Flying buttresses',
        ],
        correctOptionIndex: 0,
        explanation: 'Roman engineers stacked semicircular stone arches in tiers.',
        historicalContext: 'Pont du Gard stands as an enduring example in Gaul.',
        tags: ['engineering', 'rome'],
      );

      final tf = QuizQuestion.trueFalse(
        id: 'q-rosetta-tf',
        topicId: 'topic-rosetta',
        categoryId: 'cat-scripts',
        prompt: 'The Rosetta Stone includes inscriptions in three distinct scripts.',
        difficulty: QuizDifficulty.easy,
        isTrue: true,
        explanation: 'It features Hieroglyphs, Demotic, and Ancient Greek.',
      );

      expect(QuizDifficulty.easy.basePoints, lessThan(QuizDifficulty.medium.basePoints));
      expect(QuizDifficulty.medium.basePoints, lessThan(QuizDifficulty.hard.basePoints));
      expect(mcq.isCorrectSelection(0), isTrue);
      expect(mcq.isCorrectSelection(2), isFalse);
      expect(tf.options, const ['True', 'False']);
      expect(tf.correctOptionText, 'True');

      final decodedMcq = QuizQuestion.fromJson(
        jsonDecode(jsonEncode(mcq.toJson())) as Map<String, dynamic>,
      );
      expect(decodedMcq, mcq);
    });

    test('QuizAttempt supports practice/timed/mistakeReview and tracking', () {
      final now = DateTime.utc(2026, 12, 31, 6, 15);
      final attempt = QuizAttempt(
        id: 'att-1',
        learnerId: 'learner-1',
        topicId: 'topic-rosetta',
        categoryId: 'cat-scripts',
        mode: QuizMode.timed,
        difficulty: QuizDifficulty.hard,
        totalQuestions: 4,
        correctAnswers: 3,
        scorePoints: 105,
        durationSeconds: 48,
        timeLimitSeconds: 60,
        completedAt: now,
        mistakenQuestionIds: const ['q-rosetta-2'],
        answersByQuestionId: const {'q-rosetta-1': 0, 'q-rosetta-2': 2},
      );

      expect(attempt.accuracy, 0.75);
      expect(attempt.accuracyPercent, 75);
      expect(attempt.mistakeCount, 1);
      expect(attempt.isPerfect, isFalse);

      final decoded = QuizAttempt.fromJson(
        jsonDecode(jsonEncode(attempt.toJson())) as Map<String, dynamic>,
      );
      expect(decoded, attempt);
    });

    test('MistakenQuestionRecord tracks repeat mistakes and resolution', () {
      final t1 = DateTime.utc(2026, 12, 30, 10, 0);
      final t2 = DateTime.utc(2026, 12, 31, 10, 0);
      final record = MistakenQuestionRecord(
        questionId: 'q-rosetta-2',
        topicId: 'topic-rosetta',
        selectedOptionIndex: 2,
        correctOptionIndex: 1,
        lastMistakenAt: t1,
      );

      final repeated = record.recordRepeatMistake(selectedIndex: 3, at: t2);
      expect(repeated.mistakeCount, 2);
      expect(repeated.resolved, isFalse);
      expect(repeated.selectedOptionIndex, 3);

      final resolved = repeated.markResolved();
      expect(resolved.resolved, isTrue);

      final decoded = MistakenQuestionRecord.fromJson(
        jsonDecode(jsonEncode(resolved.toJson())) as Map<String, dynamic>,
      );
      expect(decoded, resolved);
    });
  });
}
