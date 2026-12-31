import 'package:flutter/foundation.dart';

import 'quiz_question.dart';

/// Tracks an individual question missed during a quiz for Mistake Review mode.
@immutable
class MistakenQuestionRecord {
  const MistakenQuestionRecord({
    required this.questionId,
    this.topicId = '',
    this.selectedOptionIndex,
    required this.correctOptionIndex,
    this.mistakeCount = 1,
    required this.lastMistakenAt,
    this.resolved = false,
  });

  factory MistakenQuestionRecord.fromJson(Map<String, dynamic> json) {
    return MistakenQuestionRecord(
      questionId: json['questionId'] as String? ?? '',
      topicId: json['topicId'] as String? ?? '',
      selectedOptionIndex: (json['selectedOptionIndex'] as num?)?.toInt(),
      correctOptionIndex: (json['correctOptionIndex'] as num?)?.toInt() ?? 0,
      mistakeCount: (json['mistakeCount'] as num?)?.toInt() ?? 1,
      lastMistakenAt: DateTime.tryParse(
            json['lastMistakenAt'] as String? ?? '',
          ) ??
          DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
      resolved: json['resolved'] as bool? ?? false,
    );
  }

  final String questionId;
  final String topicId;
  final int? selectedOptionIndex;
  final int correctOptionIndex;
  final int mistakeCount;
  final DateTime lastMistakenAt;
  final bool resolved;

  MistakenQuestionRecord recordRepeatMistake({
    required int? selectedIndex,
    required DateTime at,
  }) {
    return copyWith(
      selectedOptionIndex: selectedIndex,
      mistakeCount: mistakeCount + 1,
      lastMistakenAt: at,
      resolved: false,
    );
  }

  MistakenQuestionRecord markResolved() => copyWith(resolved: true);

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'questionId': questionId,
      'topicId': topicId,
      'selectedOptionIndex': selectedOptionIndex,
      'correctOptionIndex': correctOptionIndex,
      'mistakeCount': mistakeCount,
      'lastMistakenAt': lastMistakenAt.toUtc().toIso8601String(),
      'resolved': resolved,
    };
  }

  MistakenQuestionRecord copyWith({
    String? questionId,
    String? topicId,
    int? selectedOptionIndex,
    int? correctOptionIndex,
    int? mistakeCount,
    DateTime? lastMistakenAt,
    bool? resolved,
  }) {
    return MistakenQuestionRecord(
      questionId: questionId ?? this.questionId,
      topicId: topicId ?? this.topicId,
      selectedOptionIndex: selectedOptionIndex ?? this.selectedOptionIndex,
      correctOptionIndex: correctOptionIndex ?? this.correctOptionIndex,
      mistakeCount: mistakeCount ?? this.mistakeCount,
      lastMistakenAt: lastMistakenAt ?? this.lastMistakenAt,
      resolved: resolved ?? this.resolved,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is MistakenQuestionRecord &&
            other.questionId == questionId &&
            other.topicId == topicId &&
            other.selectedOptionIndex == selectedOptionIndex &&
            other.correctOptionIndex == correctOptionIndex &&
            other.mistakeCount == mistakeCount &&
            other.lastMistakenAt.toUtc() == lastMistakenAt.toUtc() &&
            other.resolved == resolved);
  }

  @override
  int get hashCode => Object.hash(
        questionId,
        topicId,
        selectedOptionIndex,
        correctOptionIndex,
        mistakeCount,
        lastMistakenAt.toUtc(),
        resolved,
      );
}

/// Records the outcome, mode, difficulty, and mistaken questions of a quiz session.
@immutable
class QuizAttempt {
  const QuizAttempt({
    required this.id,
    this.learnerId = '',
    this.topicId = '',
    this.categoryId = '',
    required this.mode,
    required this.difficulty,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.scorePoints,
    this.durationSeconds = 0,
    this.timeLimitSeconds,
    required this.completedAt,
    this.mistakenQuestionIds = const <String>[],
    this.answersByQuestionId = const <String, int>{},
  });

  factory QuizAttempt.fromJson(Map<String, dynamic> json) {
    final rawAnswers =
        json['answersByQuestionId'] as Map<String, dynamic>? ?? const {};
    return QuizAttempt(
      id: json['id'] as String? ?? '',
      learnerId: json['learnerId'] as String? ?? '',
      topicId: json['topicId'] as String? ?? '',
      categoryId: json['categoryId'] as String? ?? '',
      mode: QuizMode.fromName(json['mode'] as String?),
      difficulty: QuizDifficulty.fromName(json['difficulty'] as String?),
      totalQuestions: (json['totalQuestions'] as num?)?.toInt() ?? 0,
      correctAnswers: (json['correctAnswers'] as num?)?.toInt() ?? 0,
      scorePoints: (json['scorePoints'] as num?)?.toInt() ?? 0,
      durationSeconds: (json['durationSeconds'] as num?)?.toInt() ?? 0,
      timeLimitSeconds: (json['timeLimitSeconds'] as num?)?.toInt(),
      completedAt: DateTime.tryParse(json['completedAt'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
      mistakenQuestionIds:
          (json['mistakenQuestionIds'] as List<dynamic>? ?? const <dynamic>[])
              .map((e) => e.toString())
              .toList(growable: false),
      answersByQuestionId: rawAnswers.map(
        (key, value) => MapEntry(key, (value as num).toInt()),
      ),
    );
  }

  final String id;
  final String learnerId;
  final String topicId;
  final String categoryId;
  final QuizMode mode;
  final QuizDifficulty difficulty;
  final int totalQuestions;
  final int correctAnswers;
  final int scorePoints;
  final int durationSeconds;
  final int? timeLimitSeconds;
  final DateTime completedAt;
  final List<String> mistakenQuestionIds;
  final Map<String, int> answersByQuestionId;

  double get accuracy =>
      totalQuestions <= 0 ? 0.0 : correctAnswers / totalQuestions;

  int get accuracyPercent => (accuracy * 100).round();

  int get mistakeCount => mistakenQuestionIds.length;

  bool get isPerfect => totalQuestions > 0 && correctAnswers == totalQuestions;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'learnerId': learnerId,
      'topicId': topicId,
      'categoryId': categoryId,
      'mode': mode.name,
      'difficulty': difficulty.name,
      'totalQuestions': totalQuestions,
      'correctAnswers': correctAnswers,
      'scorePoints': scorePoints,
      'durationSeconds': durationSeconds,
      'timeLimitSeconds': timeLimitSeconds,
      'completedAt': completedAt.toUtc().toIso8601String(),
      'mistakenQuestionIds': mistakenQuestionIds,
      'answersByQuestionId': answersByQuestionId,
    };
  }

  QuizAttempt copyWith({
    String? id,
    String? learnerId,
    String? topicId,
    String? categoryId,
    QuizMode? mode,
    QuizDifficulty? difficulty,
    int? totalQuestions,
    int? correctAnswers,
    int? scorePoints,
    int? durationSeconds,
    int? timeLimitSeconds,
    DateTime? completedAt,
    List<String>? mistakenQuestionIds,
    Map<String, int>? answersByQuestionId,
  }) {
    return QuizAttempt(
      id: id ?? this.id,
      learnerId: learnerId ?? this.learnerId,
      topicId: topicId ?? this.topicId,
      categoryId: categoryId ?? this.categoryId,
      mode: mode ?? this.mode,
      difficulty: difficulty ?? this.difficulty,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      correctAnswers: correctAnswers ?? this.correctAnswers,
      scorePoints: scorePoints ?? this.scorePoints,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      timeLimitSeconds: timeLimitSeconds ?? this.timeLimitSeconds,
      completedAt: completedAt ?? this.completedAt,
      mistakenQuestionIds: mistakenQuestionIds ?? this.mistakenQuestionIds,
      answersByQuestionId: answersByQuestionId ?? this.answersByQuestionId,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is QuizAttempt &&
            other.id == id &&
            other.learnerId == learnerId &&
            other.topicId == topicId &&
            other.categoryId == categoryId &&
            other.mode == mode &&
            other.difficulty == difficulty &&
            other.totalQuestions == totalQuestions &&
            other.correctAnswers == correctAnswers &&
            other.scorePoints == scorePoints &&
            other.durationSeconds == durationSeconds &&
            other.timeLimitSeconds == timeLimitSeconds &&
            other.completedAt.toUtc() == completedAt.toUtc() &&
            listEquals(other.mistakenQuestionIds, mistakenQuestionIds) &&
            mapEquals(other.answersByQuestionId, answersByQuestionId));
  }

  @override
  int get hashCode => Object.hash(
        id,
        learnerId,
        topicId,
        categoryId,
        mode,
        difficulty,
        totalQuestions,
        correctAnswers,
        scorePoints,
        durationSeconds,
        timeLimitSeconds,
        completedAt.toUtc(),
        Object.hashAll(mistakenQuestionIds),
        Object.hashAll(answersByQuestionId.entries),
      );
}
