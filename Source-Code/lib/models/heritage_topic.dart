import 'package:flutter/foundation.dart';

import 'learning_fact.dart';

/// A focused cultural or historical topic within a [HeritageCategory].
@immutable
class HeritageTopic {
  const HeritageTopic({
    required this.id,
    this.categoryId = '',
    required this.title,
    required this.region,
    required this.era,
    required this.summary,
    this.tags = const <String>[],
    this.factText = '',
    this.example = '',
    this.historicalContext = '',
    this.facts = const <LearningFact>[],
  });

  factory HeritageTopic.fromJson(Map<String, dynamic> json) {
    return HeritageTopic(
      id: json['id'] as String? ?? '',
      categoryId: json['categoryId'] as String? ?? '',
      title: json['title'] as String? ?? '',
      region: json['region'] as String? ?? '',
      era: json['era'] as String? ?? '',
      summary: json['summary'] as String? ?? '',
      tags: (json['tags'] as List<dynamic>? ?? const <dynamic>[])
          .map((e) => e.toString())
          .toList(growable: false),
      factText: json['factText'] as String? ?? '',
      example: json['example'] as String? ?? '',
      historicalContext: json['historicalContext'] as String? ?? '',
      facts: (json['facts'] as List<dynamic>? ?? const <dynamic>[])
          .whereType<Map<String, dynamic>>()
          .map(LearningFact.fromJson)
          .toList(growable: false),
    );
  }

  final String id;
  final String categoryId;
  final String title;
  final String region;
  final String era;
  final String summary;
  final List<String> tags;
  final String factText;
  final String example;
  final String historicalContext;
  final List<LearningFact> facts;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'categoryId': categoryId,
      'title': title,
      'region': region,
      'era': era,
      'summary': summary,
      'tags': tags,
      'factText': factText,
      'example': example,
      'historicalContext': historicalContext,
      'facts': facts.map((f) => f.toJson()).toList(growable: false),
    };
  }

  HeritageTopic copyWith({
    String? id,
    String? categoryId,
    String? title,
    String? region,
    String? era,
    String? summary,
    List<String>? tags,
    String? factText,
    String? example,
    String? historicalContext,
    List<LearningFact>? facts,
  }) {
    return HeritageTopic(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      title: title ?? this.title,
      region: region ?? this.region,
      era: era ?? this.era,
      summary: summary ?? this.summary,
      tags: tags ?? this.tags,
      factText: factText ?? this.factText,
      example: example ?? this.example,
      historicalContext: historicalContext ?? this.historicalContext,
      facts: facts ?? this.facts,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HeritageTopic &&
            other.id == id &&
            other.categoryId == categoryId &&
            other.title == title &&
            other.region == region &&
            other.era == era &&
            other.summary == summary &&
            listEquals(other.tags, tags) &&
            other.factText == factText &&
            other.example == example &&
            other.historicalContext == historicalContext &&
            listEquals(other.facts, facts));
  }

  @override
  int get hashCode => Object.hash(
        id,
        categoryId,
        title,
        region,
        era,
        summary,
        Object.hashAll(tags),
        factText,
        example,
        historicalContext,
        Object.hashAll(facts),
      );
}
