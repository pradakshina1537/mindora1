import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mindora/data/heritage_topic_data.dart';
import 'package:mindora/theme/mindora_theme.dart';
import 'package:mindora/widgets/daily_spotlight_card.dart';
import 'package:mindora/widgets/topic_card.dart';

void main() {
  group('DailySpotlightCard & TopicCard widgets', () {
    final topic = HeritageTopicData.topicById('arch-stepwells')!;

    testWidgets(
        'DailySpotlightCard renders badges, studied checkmark, bookmark, and actions',
        (tester) async {
      var bookmarked = false;
      var readTapped = false;
      var flashcardsTapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: MindoraTheme.light,
          home: Scaffold(
            body: DailySpotlightCard(
              topic: topic,
              isBookmarked: bookmarked,
              isStudied: true,
              onToggleBookmark: () => bookmarked = !bookmarked,
              onRead: () => readTapped = true,
              onFlashcards: () => flashcardsTapped = true,
            ),
          ),
        ),
      );

      expect(find.text('DAILY SPOTLIGHT'), findsOneWidget);
      expect(find.text(topic.title), findsOneWidget);
      expect(find.text(topic.region), findsOneWidget);
      expect(find.text(topic.era), findsOneWidget);
      expect(find.text('Studied'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.bookmark_border));
      expect(bookmarked, isTrue);

      await tester.tap(find.text('Read'));
      await tester.tap(find.text('Flashcards'));
      expect(readTapped, isTrue);
      expect(flashcardsTapped, isTrue);
    });

    testWidgets('TopicCard renders archival metadata and balanced buttons',
        (tester) async {
      var bookmarked = true;
      var readCount = 0;
      var flashcardCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          theme: MindoraTheme.dark,
          home: Scaffold(
            body: TopicCard(
              topic: topic,
              isBookmarked: bookmarked,
              isStudied: false,
              onToggleBookmark: () => bookmarked = !bookmarked,
              onRead: () => readCount++,
              onFlashcards: () => flashcardCount++,
            ),
          ),
        ),
      );

      expect(find.text(topic.title), findsOneWidget);
      expect(find.text(topic.region), findsOneWidget);
      expect(find.text(topic.era), findsOneWidget);
      expect(find.text('Studied'), findsNothing);
      expect(find.byIcon(Icons.bookmark), findsOneWidget);

      await tester.tap(find.byIcon(Icons.bookmark));
      await tester.tap(find.text('Read'));
      await tester.tap(find.text('Flashcards'));

      expect(bookmarked, isFalse);
      expect(readCount, 1);
      expect(flashcardCount, 1);
    });
  });
}
