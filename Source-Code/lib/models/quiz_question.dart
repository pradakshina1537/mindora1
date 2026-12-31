import 'package:flutter/foundation.dart';

/// Difficulty tiers supported by Mindora heritage quizzes.
enum QuizDifficulty {
  easy,
  medium,
  hard;

  static QuizDifficulty fromName(String? value) {
    return QuizDifficulty.values.firstWhere(
      (e) => e.name == value,
      orElse: () => QuizDifficulty.medium,
    );
  }

  String get label => switch (this) {
        QuizDifficulty.easy => 'Easy',
        QuizDifficulty.medium => 'Medium',
        QuizDifficulty.hard => 'Hard',
      };

  int get basePoints => switch (this) {
        QuizDifficulty.easy => 10,
        QuizDifficulty.medium => 20,
        QuizDifficulty.hard => 35,
      };
}

/// Question formats supported by Mindora quizzes.
enum QuizQuestionType {
  multipleChoice,
  trueFalse;

  static QuizQuestionType fromName(String? value) {
    return QuizQuestionType.values.firstWhere(
      (e) => e.name == value,
      orElse: () => QuizQuestionType.multipleChoice,
    );
  }
}

/// Quiz play modes including mistake-review loops.
enum QuizMode {
  practice,
  timed,
  mistakeReview;

  static QuizMode fromName(String? value) {
    return QuizMode.values.firstWhere(
      (e) => e.name == value,
      orElse: () => QuizMode.practice,
    );
  }

  String get label => switch (this) {
        QuizMode.practice => 'Practice',
        QuizMode.timed => 'Timed',
        QuizMode.mistakeReview => 'Mistake Review',
      };
}

/// A single heritage quiz question supporting multiple-choice and true/false formats.
@immutable
class QuizQuestion {
  const QuizQuestion({
    required this.id,
    this.topicId = '',
    this.categoryId = '',
    required this.prompt,
    required this.type,
    required this.difficulty,
    required this.options,
    required this.correctOptionIndex,
    this.explanation = '',
    this.historicalContext = '',
    this.tags = const <String>[],
  });

  /// Convenience factory for True/False heritage questions.
  factory QuizQuestion.trueFalse({
    required String id,
    String topicId = '',
    String categoryId = '',
    required String prompt,
    required QuizDifficulty difficulty,
    required bool isTrue,
    String explanation = '',
    String historicalContext = '',
    List<String> tags = const <String>[],
  }) {
    return QuizQuestion(
      id: id,
      topicId: topicId,
      categoryId: categoryId,
      prompt: prompt,
      type: QuizQuestionType.trueFalse,
      difficulty: difficulty,
      options: const <String>['True', 'False'],
      correctOptionIndex: isTrue ? 0 : 1,
      explanation: explanation,
      historicalContext: historicalContext,
      tags: tags,
    );
  }

  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    final type = QuizQuestionType.fromName(json['type'] as String?);
    final rawOptions = (json['options'] as List<dynamic>? ?? const <dynamic>[])
        .map((e) => e.toString())
        .toList(growable: false);
    final options = rawOptions.isEmpty && type == QuizQuestionType.trueFalse
        ? const <String>['True', 'False']
        : rawOptions;

    return QuizQuestion(
      id: json['id'] as String? ?? '',
      topicId: json['topicId'] as String? ?? '',
      categoryId: json['categoryId'] as String? ?? '',
      prompt: json['prompt'] as String? ?? '',
      type: type,
      difficulty: QuizDifficulty.fromName(json['difficulty'] as String?),
      options: options,
      correctOptionIndex: (json['correctOptionIndex'] as num?)?.toInt() ?? 0,
      explanation: json['explanation'] as String? ?? '',
      historicalContext: json['historicalContext'] as String? ?? '',
      tags: (json['tags'] as List<dynamic>? ?? const <dynamic>[])
          .map((e) => e.toString())
          .toList(growable: false),
    );
  }

  final String id;
  final String topicId;
  final String categoryId;
  final String prompt;
  final QuizQuestionType type;
  final QuizDifficulty difficulty;
  final List<String> options;
  final int correctOptionIndex;
  final String explanation;
  final String historicalContext;
  final List<String> tags;

  bool isCorrectSelection(int? selectedIndex) =>
      selectedIndex != null && selectedIndex == correctOptionIndex;

  String get correctOptionText {
    if (correctOptionIndex >= 0 && correctOptionIndex < options.length) {
      return options[correctOptionIndex];
    }
    return '';
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'topicId': topicId,
      'categoryId': categoryId,
      'prompt': prompt,
      'type': type.name,
      'difficulty': difficulty.name,
      'options': options,
      'correctOptionIndex': correctOptionIndex,
      'explanation': explanation,
      'historicalContext': historicalContext,
      'tags': tags,
    };
  }

  QuizQuestion copyWith({
    String? id,
    String? topicId,
    String? categoryId,
    String? prompt,
    QuizQuestionType? type,
    QuizDifficulty? difficulty,
    List<String>? options,
    int? correctOptionIndex,
    String? explanation,
    String? historicalContext,
    List<String>? tags,
  }) {
    return QuizQuestion(
      id: id ?? this.id,
      topicId: topicId ?? this.topicId,
      categoryId: categoryId ?? this.categoryId,
      prompt: prompt ?? this.prompt,
      type: type ?? this.type,
      difficulty: difficulty ?? this.difficulty,
      options: options ?? this.options,
      correctOptionIndex: correctOptionIndex ?? this.correctOptionIndex,
      explanation: explanation ?? this.explanation,
      historicalContext: historicalContext ?? this.historicalContext,
      tags: tags ?? this.tags,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is QuizQuestion &&
            other.id == id &&
            other.topicId == topicId &&
            other.categoryId == categoryId &&
            other.prompt == prompt &&
            other.type == type &&
            other.difficulty == difficulty &&
            listEquals(other.options, options) &&
            other.correctOptionIndex == correctOptionIndex &&
            other.explanation == explanation &&
            other.historicalContext == historicalContext &&
            listEquals(other.tags, tags));
  }

  @override
  int get hashCode => Object.hash(
        id,
        topicId,
        categoryId,
        prompt,
        type,
        difficulty,
        Object.hashAll(options),
        correctOptionIndex,
        explanation,
        historicalContext,
        Object.hashAll(tags),
      );
}
