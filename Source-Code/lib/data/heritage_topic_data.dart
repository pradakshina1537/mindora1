import '../models/heritage_models.dart';
import 'categories/architecture_sacred_data.dart';
import 'categories/arts_science_traditions_data.dart';
import 'categories/scripts_trade_data.dart';

/// Offline curated cultural heritage dataset containing 7 categories,
/// 42 topics, and 84 structured learning facts.
abstract final class HeritageTopicData {
  static const List<HeritageCategory> categories = <HeritageCategory>[
    architectureCategory,
    sacredCategory,
    scriptsCategory,
    tradeCategory,
    artsCategory,
    scienceCategory,
    traditionsCategory,
  ];

  static final List<HeritageTopic> topics = categories
      .expand((category) => category.topics)
      .toList(growable: false);

  static final List<LearningFact> facts = topics
      .expand((topic) => topic.facts)
      .toList(growable: false);

  static HeritageCategory? categoryById(String id) {
    for (final category in categories) {
      if (category.id == id) return category;
    }
    return null;
  }

  static HeritageTopic? topicById(String id) {
    for (final topic in topics) {
      if (topic.id == id) return topic;
    }
    return null;
  }

  static List<HeritageTopic> topicsForCategory(String categoryId) {
    return categoryById(categoryId)?.topics ?? const <HeritageTopic>[];
  }

  static List<HeritageTopic> searchTopics(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return topics;
    return topics.where((topic) {
      return topic.title.toLowerCase().contains(normalized) ||
          topic.region.toLowerCase().contains(normalized) ||
          topic.era.toLowerCase().contains(normalized) ||
          topic.summary.toLowerCase().contains(normalized) ||
          topic.tags.any((tag) => tag.toLowerCase().contains(normalized));
    }).toList(growable: false);
  }
}
