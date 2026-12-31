import 'package:flutter_test/flutter_test.dart';

import 'package:mindora/data/heritage_topic_data.dart';
import 'package:mindora/data/quiz_questions_data.dart';
import 'package:mindora/models/quiz_models.dart';

void main() {
  group('QuizQuestionsData offline question bank', () {
    test('contains 80+ unique questions across all categories and difficulties',
        () {
      expect(QuizQuestionsData.all.length, greaterThanOrEqualTo(80));

      final ids = QuizQuestionsData.all.map((q) => q.id).toList();
      expect(ids.toSet().length, ids.length);

      for (final category in HeritageTopicData.categories) {
        final categoryQuestions = QuizQuestionsData.byCategory(category.id);
        expect(
          categoryQuestions.length,
          greaterThanOrEqualTo(10),
          reason: 'Category ${category.id} should have ample offline questions',
        );
      }

      for (final difficulty in QuizDifficulty.values) {
        expect(
          QuizQuestionsData.byDifficulty(difficulty).length,
          greaterThanOrEqualTo(20),
          reason: 'Difficulty ${difficulty.name} should be well represented',
        );
      }
    });

    test('includes both multipleChoice and trueFalse questions with explanations',
        () {
      final mcq = QuizQuestionsData.all
          .where((q) => q.type == QuizQuestionType.multipleChoice)
          .toList();
      final tf = QuizQuestionsData.all
          .where((q) => q.type == QuizQuestionType.trueFalse)
          .toList();

      expect(mcq.length, greaterThanOrEqualTo(50));
      expect(tf.length, greaterThanOrEqualTo(20));

      for (final q in QuizQuestionsData.all) {
        expect(q.prompt.trim(), isNotEmpty, reason: q.id);
        expect(q.explanation.trim(), isNotEmpty, reason: q.id);
        expect(q.options.length, greaterThanOrEqualTo(2), reason: q.id);
        expect(
          q.correctOptionIndex,
          inInclusiveRange(0, q.options.length - 1),
          reason: q.id,
        );
        if (q.type == QuizQuestionType.trueFalse) {
          expect(q.options, const ['True', 'False'], reason: q.id);
        }
      }
    });
  });
}
