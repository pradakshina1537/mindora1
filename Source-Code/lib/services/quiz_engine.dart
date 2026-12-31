import 'dart:math';

import '../data/quiz_questions_data.dart';
import '../models/quiz_models.dart';

/// Itemized XP reward breakdown for a completed quiz session.
class QuizXpBreakdown {
  const QuizXpBreakdown({
    required this.baseScoreXp,
    required this.accuracyBonusXp,
    required this.streakBonusXp,
    required this.modeBonusXp,
    required this.difficultyBonusXp,
    required this.totalXp,
  });

  final int baseScoreXp;
  final int accuracyBonusXp;
  final int streakBonusXp;
  final int modeBonusXp;
  final int difficultyBonusXp;
  final int totalXp;
}

/// Aggregated outcome returned after grading a completed quiz session.
class QuizSessionResult {
  const QuizSessionResult({
    required this.attempt,
    required this.xpEarned,
    required this.xpBreakdown,
    required this.maxAnswerStreak,
    required this.resolvedQuestionIds,
  });

  final QuizAttempt attempt;
  final int xpEarned;
  final QuizXpBreakdown xpBreakdown;
  final int maxAnswerStreak;
  final List<String> resolvedQuestionIds;
}

/// Core quiz orchestration engine handling question filtering, weighted scoring,
/// answer streaks, duration formatting, and XP rewards.
class QuizEngine {
  const QuizEngine({this.questionBank});

  final List<QuizQuestion>? questionBank;

  List<QuizQuestion> get _pool => questionBank ?? QuizQuestionsData.all;

  /// Filters the question pool by [categoryId], [topicId], [difficulty], [type],
  /// and [mistakeBankIds] (when [onlyMistakes] or [mode] == [QuizMode.mistakeReview]).
  List<QuizQuestion> filterQuestions({
    String? categoryId,
    String? topicId,
    QuizDifficulty? difficulty,
    QuizQuestionType? type,
    QuizMode mode = QuizMode.practice,
    Iterable<String> mistakeBankIds = const <String>[],
    bool onlyMistakes = false,
    bool shuffle = false,
    int? limit,
    Random? random,
  }) {
    final mistakeSet = mistakeBankIds.toSet();
    final filterByMistakes = onlyMistakes || mode == QuizMode.mistakeReview;

    final filtered = _pool.where((q) {
      if (categoryId != null &&
          categoryId.isNotEmpty &&
          categoryId != 'all' &&
          q.categoryId != categoryId) {
        return false;
      }
      if (topicId != null && topicId.isNotEmpty && q.topicId != topicId) {
        return false;
      }
      if (difficulty != null && q.difficulty != difficulty) {
        return false;
      }
      if (type != null && q.type != type) {
        return false;
      }
      if (filterByMistakes && !mistakeSet.contains(q.id)) {
        return false;
      }
      return true;
    }).toList();

    if (shuffle && filtered.length > 1) {
      filtered.shuffle(random);
    }

    if (limit != null && limit > 0 && filtered.length > limit) {
      return List<QuizQuestion>.unmodifiable(filtered.take(limit));
    }

    return List<QuizQuestion>.unmodifiable(filtered);
  }

  /// Updates an in-quiz consecutive answer streak.
  int updateAnswerStreak(int currentStreak, {required bool isCorrect}) {
    if (!isCorrect) return 0;
    return currentStreak < 0 ? 1 : currentStreak + 1;
  }

  /// Computes weighted points for a single question based on difficulty,
  /// quiz mode, and the resulting consecutive answer streak.
  int computeQuestionScore({
    required QuizDifficulty difficulty,
    required QuizMode mode,
    required int answerStreakAfterAnswer,
    required bool isCorrect,
  }) {
    if (!isCorrect) return 0;

    final base = difficulty.basePoints;
    final modeFactor = switch (mode) {
      QuizMode.practice => 1.0,
      QuizMode.mistakeReview => 1.15,
      QuizMode.timed => 1.25,
    };
    final streakBonus = min(max(answerStreakAfterAnswer - 1, 0), 5) * 4;
    return (base * modeFactor).round() + streakBonus;
  }

  /// Computes an itemized XP breakdown for a finished quiz session.
  QuizXpBreakdown calculateXpBreakdown({
    required int scorePoints,
    required int correctAnswers,
    required int totalQuestions,
    required int maxAnswerStreak,
    required QuizMode mode,
    required QuizDifficulty difficulty,
  }) {
    if (totalQuestions <= 0 || correctAnswers <= 0) {
      final effort = totalQuestions > 0 ? 5 : 0;
      return QuizXpBreakdown(
        baseScoreXp: effort,
        accuracyBonusXp: 0,
        streakBonusXp: 0,
        modeBonusXp: 0,
        difficultyBonusXp: 0,
        totalXp: effort,
      );
    }

    final accuracy = correctAnswers / totalQuestions;
    final baseXp = (scorePoints * 0.5).round();
    final accuracyBonus = accuracy == 1.0
        ? 25
        : (accuracy >= 0.8 ? 12 : (accuracy >= 0.6 ? 5 : 0));
    final streakBonus = maxAnswerStreak * 3;
    final modeBonus = switch (mode) {
      QuizMode.practice => 0,
      QuizMode.timed => 10,
      QuizMode.mistakeReview => 15,
    };
    final difficultyBonus = switch (difficulty) {
      QuizDifficulty.easy => 0,
      QuizDifficulty.medium => 5,
      QuizDifficulty.hard => 12,
    };
    final total = max(
      5,
      baseXp + accuracyBonus + streakBonus + modeBonus + difficultyBonus,
    );

    return QuizXpBreakdown(
      baseScoreXp: baseXp,
      accuracyBonusXp: accuracyBonus,
      streakBonusXp: streakBonus,
      modeBonusXp: modeBonus,
      difficultyBonusXp: difficultyBonus,
      totalXp: total,
    );
  }

  /// Calculates total XP earned for a finished quiz session.
  int calculateXpReward({
    required int scorePoints,
    required int correctAnswers,
    required int totalQuestions,
    required int maxAnswerStreak,
    required QuizMode mode,
    required QuizDifficulty difficulty,
  }) {
    return calculateXpBreakdown(
      scorePoints: scorePoints,
      correctAnswers: correctAnswers,
      totalQuestions: totalQuestions,
      maxAnswerStreak: maxAnswerStreak,
      mode: mode,
      difficulty: difficulty,
    ).totalXp;
  }

  /// Formats a duration in seconds as `MM:SS` (or `HH:MM:SS` when >= 1 hour).
  String formatDuration(int totalSeconds) {
    final safeSeconds = max(0, totalSeconds);
    final hours = safeSeconds ~/ 3600;
    final minutes = (safeSeconds % 3600) ~/ 60;
    final seconds = safeSeconds % 60;

    String twoDigits(int n) => n.toString().padLeft(2, '0');
    if (hours > 0) {
      return '${twoDigits(hours)}:${twoDigits(minutes)}:${twoDigits(seconds)}';
    }
    return '${twoDigits(minutes)}:${twoDigits(seconds)}';
  }

  /// Evaluates a full list of [questions] against [answersByQuestionId],
  /// returning a graded [QuizSessionResult] with weighted score, streaks, and XP.
  QuizSessionResult evaluateAttempt({
    required String attemptId,
    required String learnerId,
    String topicId = '',
    String categoryId = '',
    required QuizMode mode,
    required QuizDifficulty difficulty,
    required List<QuizQuestion> questions,
    required Map<String, int> answersByQuestionId,
    int durationSeconds = 0,
    int? timeLimitSeconds,
    DateTime? completedAt,
  }) {
    var correctCount = 0;
    var scorePoints = 0;
    var activeStreak = 0;
    var maxStreak = 0;
    final mistakenIds = <String>[];
    final resolvedIds = <String>[];

    for (final q in questions) {
      final selected = answersByQuestionId[q.id];
      final isCorrect = q.isCorrectSelection(selected);
      activeStreak = updateAnswerStreak(activeStreak, isCorrect: isCorrect);
      if (activeStreak > maxStreak) {
        maxStreak = activeStreak;
      }

      if (isCorrect) {
        correctCount++;
        resolvedIds.add(q.id);
        scorePoints += computeQuestionScore(
          difficulty: q.difficulty,
          mode: mode,
          answerStreakAfterAnswer: activeStreak,
          isCorrect: true,
        );
      } else {
        mistakenIds.add(q.id);
      }
    }

    final breakdown = calculateXpBreakdown(
      scorePoints: scorePoints,
      correctAnswers: correctCount,
      totalQuestions: questions.length,
      maxAnswerStreak: maxStreak,
      mode: mode,
      difficulty: difficulty,
    );
    final xp = breakdown.totalXp;

    final attempt = QuizAttempt(
      id: attemptId,
      learnerId: learnerId,
      topicId: topicId,
      categoryId: categoryId,
      mode: mode,
      difficulty: difficulty,
      totalQuestions: questions.length,
      correctAnswers: correctCount,
      scorePoints: scorePoints,
      durationSeconds: max(0, durationSeconds),
      timeLimitSeconds: timeLimitSeconds,
      completedAt: (completedAt ?? DateTime.now()).toUtc(),
      mistakenQuestionIds: List<String>.unmodifiable(mistakenIds),
      answersByQuestionId: Map<String, int>.unmodifiable(answersByQuestionId),
    );

    return QuizSessionResult(
      attempt: attempt,
      xpEarned: xp,
      xpBreakdown: breakdown,
      maxAnswerStreak: maxStreak,
      resolvedQuestionIds: List<String>.unmodifiable(resolvedIds),
    );
  }
}
