import 'package:flutter_test/flutter_test.dart';

import 'package:mindora/data/heritage_topic_data.dart';

void main() {
  group('HeritageTopicData catalog integrity', () {
    test('contains 6+ categories, 40+ topics, and 80+ learning facts', () {
      expect(HeritageTopicData.categories.length, greaterThanOrEqualTo(6));
      expect(HeritageTopicData.topics.length, greaterThanOrEqualTo(40));
      expect(HeritageTopicData.facts.length, greaterThanOrEqualTo(80));
    });

    test('all category, topic, and fact IDs are unique and non-empty', () {
      final categoryIds =
          HeritageTopicData.categories.map((c) => c.id).toList();
      final topicIds = HeritageTopicData.topics.map((t) => t.id).toList();
      final factIds = HeritageTopicData.facts.map((f) => f.id).toList();

      expect(categoryIds.every((id) => id.isNotEmpty), isTrue);
      expect(topicIds.every((id) => id.isNotEmpty), isTrue);
      expect(factIds.every((id) => id.isNotEmpty), isTrue);

      expect(categoryIds.toSet().length, categoryIds.length);
      expect(topicIds.toSet().length, topicIds.length);
      expect(factIds.toSet().length, factIds.length);
    });

    test('every learning fact includes factText, example, and historicalContext',
        () {
      for (final category in HeritageTopicData.categories) {
        for (final topic in category.topics) {
          expect(topic.categoryId, category.id, reason: topic.id);
          for (final fact in topic.facts) {
            expect(fact.topicId, topic.id, reason: fact.id);
          }
        }
      }

      for (final fact in HeritageTopicData.facts) {
        expect(fact.title.trim(), isNotEmpty, reason: fact.id);
        expect(fact.region.trim(), isNotEmpty, reason: fact.id);
        expect(fact.era.trim(), isNotEmpty, reason: fact.id);
        expect(fact.summary.trim(), isNotEmpty, reason: fact.id);
        expect(fact.factText.trim(), isNotEmpty, reason: fact.id);
        expect(fact.example.trim(), isNotEmpty, reason: fact.id);
        expect(fact.historicalContext.trim(), isNotEmpty, reason: fact.id);
      }
    });

    test('lookup and search helpers resolve topics accurately', () {
      final topic = HeritageTopicData.topicById('arch-stepwells');
      expect(topic, isNotNull);
      expect(topic!.facts.length, greaterThanOrEqualTo(2));

      final rosettaResults = HeritageTopicData.searchTopics('Rosetta');
      expect(rosettaResults.any((t) => t.id == 'script-rosetta'), isTrue);
    });
  });
}
