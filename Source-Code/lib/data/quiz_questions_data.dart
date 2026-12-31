import '../models/quiz_models.dart';
import 'questions/questions_part_a.dart';
import 'questions/questions_part_b.dart';

/// Offline bank of 84 curated heritage quiz questions across all 7 categories
/// and 3 difficulty tiers (easy, medium, hard) in multiple-choice and true/false formats.
abstract final class QuizQuestionsData {
  static final List<QuizQuestion> all = List<QuizQuestion>.unmodifiable(
    <QuizQuestion>[
      ...quizQuestionsPartA,
      ...quizQuestionsPartB,
    ],
  );

  static QuizQuestion? byId(String id) {
    for (final q in all) {
      if (q.id == id) return q;
    }
    return null;
  }

  static List<QuizQuestion> byCategory(String categoryId) {
    return all
        .where((q) => q.categoryId == categoryId)
        .toList(growable: false);
  }

  static List<QuizQuestion> byDifficulty(QuizDifficulty difficulty) {
    return all
        .where((q) => q.difficulty == difficulty)
        .toList(growable: false);
  }
}
