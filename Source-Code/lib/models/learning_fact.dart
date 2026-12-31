import 'package:flutter/foundation.dart';

/// A single historical learning fact associated with a heritage topic.
@immutable
class LearningFact {
  const LearningFact({
    required this.id,
    this.topicId = '',
    required this.title,
    required this.region,
    required this.era,
    required this.summary,
    this.tags = const <String>[],
    required this.factText,
    required this.example,
    required this.historicalContext,
  });

  factory LearningFact.fromJson(Map<String, dynamic> json) {
    return LearningFact(
      id: json['id'] as String? ?? '',
      topicId: json['topicId'] as String? ?? '',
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
    );
  }

  final String id;
  final String topicId;
  final String title;
  final String region;
  final String era;
  final String summary;
  final List<String> tags;
  final String factText;
  final String example;
  final String historicalContext;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'topicId': topicId,
      'title': title,
      'region': region,
      'era': era,
      'summary': summary,
      'tags': tags,
      'factText': factText,
      'example': example,
      'historicalContext': historicalContext,
    };
  }

  LearningFact copyWith({
    String? id,
    String? topicId,
    String? title,
    String? region,
    String? era,
    String? summary,
    List<String>? tags,
    String? factText,
    String? example,
    String? historicalContext,
  }) {
    return LearningFact(
      id: id ?? this.id,
      topicId: topicId ?? this.topicId,
      title: title ?? this.title,
      region: region ?? this.region,
      era: era ?? this.era,
      summary: summary ?? this.summary,
      tags: tags ?? this.tags,
      factText: factText ?? this.factText,
      example: example ?? this.example,
      historicalContext: historicalContext ?? this.historicalContext,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LearningFact &&
            other.id == id &&
            other.topicId == topicId &&
            other.title == title &&
            other.region == region &&
            other.era == era &&
            other.summary == summary &&
            listEquals(other.tags, tags) &&
            other.factText == factText &&
            other.example == example &&
            other.historicalContext == historicalContext);
  }

  @override
  int get hashCode => Object.hash(
        id,
        topicId,
        title,
        region,
        era,
        summary,
        Object.hashAll(tags),
        factText,
        example,
        historicalContext,
      );
}
