import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import 'package:mindora/models/heritage_models.dart';

void main() {
  group('Heritage models JSON serialization', () {
    const sampleFact = LearningFact(
      id: 'fact-rosetta-1',
      topicId: 'topic-rosetta',
      title: 'Trilingual Decree',
      region: 'North Africa',
      era: '196 BCE',
      summary: 'A single royal decree carved in three scripts.',
      tags: ['epigraphy', 'egypt', 'linguistics'],
      factText:
          'The Rosetta Stone carries the same priestly decree in Hieroglyphs, Demotic, and Ancient Greek.',
      example:
          'Jean-Francois Champollion matched royal cartouches like Ptolemy across scripts.',
      historicalContext:
          'Issued at Memphis during the Ptolemaic dynasty under Ptolemy V Epiphanes.',
    );

    const sampleTopic = HeritageTopic(
      id: 'topic-rosetta',
      categoryId: 'cat-scripts',
      title: 'The Rosetta Stone',
      region: 'Egypt',
      era: 'Hellenistic Period',
      summary: 'The key that unlocked Egyptian hieroglyphics.',
      tags: ['stone', 'translation', 'memphis'],
      factText: 'Discovered in 1799 near Rashid (Rosetta) in the Nile Delta.',
      example: 'Greek text served as the bilingual anchor for decipherment.',
      historicalContext:
          'Demonstrates multicultural administration in Ptolemaic Egypt.',
      facts: [sampleFact],
    );

    const sampleCategory = HeritageCategory(
      id: 'cat-scripts',
      title: 'Ancient Scripts & Epigraphy',
      region: 'Mediterranean & Near East',
      era: '3200 BCE – 500 CE',
      summary: 'How early civilizations recorded law, memory, and myth.',
      tags: ['writing', 'archives'],
      factText: 'Early scripts evolved from accounting tokens to full prose.',
      example: 'Cuneiform tablets and Egyptian monumental stelae.',
      historicalContext:
          'Literacy shaped temple, trade, and imperial administration.',
      iconName: 'history_edu',
      topics: [sampleTopic],
    );

    test('LearningFact round-trips cleanly via JSON', () {
      final decoded = LearningFact.fromJson(
        jsonDecode(jsonEncode(sampleFact.toJson())) as Map<String, dynamic>,
      );
      expect(decoded, sampleFact);
      expect(decoded.factText, contains('Hieroglyphs'));
      expect(decoded.historicalContext, contains('Ptolemy V'));
    });

    test('HeritageTopic and HeritageCategory round-trip nested models', () {
      final decoded = HeritageCategory.fromJson(
        jsonDecode(jsonEncode(sampleCategory.toJson())) as Map<String, dynamic>,
      );
      expect(decoded, sampleCategory);
      expect(decoded.topics.single.facts.single, sampleFact);
      expect(decoded.topics.single.tags, ['stone', 'translation', 'memphis']);
    });

    test('fromJson handles missing optional fields safely', () {
      final minimal = HeritageTopic.fromJson(const {'id': 't1', 'title': 'Arch'});
      expect(minimal.id, 't1');
      expect(minimal.title, 'Arch');
      expect(minimal.tags, isEmpty);
      expect(minimal.facts, isEmpty);
    });
  });
}
