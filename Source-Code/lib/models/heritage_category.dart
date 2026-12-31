import 'package:flutter/foundation.dart';

import 'heritage_topic.dart';

/// Top-level heritage domain grouping related [HeritageTopic] records.
@immutable
class HeritageCategory {
  const HeritageCategory({
    required this.id,
    required this.title,
    required this.region,
    required this.era,
    required this.summary,
    this.tags = const <String>[],
    this.factText = '',
    this.example = '',
    this.historicalContext = '',
    this.iconName = 'account_balance',
    this.topics = const <HeritageTopic>[],
  });

  factory HeritageCategory.fromJson(Map<String, dynamic> json) {
    return HeritageCategory(
      id: json['id'] as String? ?? '',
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
      iconName: json['iconName'] as String? ?? 'account_balance',
      topics: (json['topics'] as List<dynamic>? ?? const <dynamic>[])
          .whereType<Map<String, dynamic>>()
          .map(HeritageTopic.fromJson)
          .toList(growable: false),
    );
  }

  final String id;
  final String title;
  final String region;
  final String era;
  final String summary;
  final List<String> tags;
  final String factText;
  final String example;
  final String historicalContext;
  final String iconName;
  final List<HeritageTopic> topics;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'region': region,
      'era': era,
      'summary': summary,
      'tags': tags,
      'factText': factText,
      'example': example,
      'historicalContext': historicalContext,
      'iconName': iconName,
      'topics': topics.map((t) => t.toJson()).toList(growable: false),
    };
  }

  HeritageCategory copyWith({
    String? id,
    String? title,
    String? region,
    String? era,
    String? summary,
    List<String>? tags,
    String? factText,
    String? example,
    String? historicalContext,
    String? iconName,
    List<HeritageTopic>? topics,
  }) {
    return HeritageCategory(
      id: id ?? this.id,
      title: title ?? this.title,
      region: region ?? this.region,
      era: era ?? this.era,
      summary: summary ?? this.summary,
      tags: tags ?? this.tags,
      factText: factText ?? this.factText,
      example: example ?? this.example,
      historicalContext: historicalContext ?? this.historicalContext,
      iconName: iconName ?? this.iconName,
      topics: topics ?? this.topics,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HeritageCategory &&
            other.id == id &&
            other.title == title &&
            other.region == region &&
            other.era == era &&
            other.summary == summary &&
            listEquals(other.tags, tags) &&
            other.factText == factText &&
            other.example == example &&
            other.historicalContext == historicalContext &&
            other.iconName == iconName &&
            listEquals(other.topics, topics));
  }

  @override
  int get hashCode => Object.hash(
        id,
        title,
        region,
        era,
        summary,
        Object.hashAll(tags),
        factText,
        example,
        historicalContext,
        iconName,
        Object.hashAll(topics),
      );
}
