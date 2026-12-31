import 'package:material_ui/material_ui.dart';

import '../providers/app_state.dart';
import '../widgets/topic_card.dart';
import 'flashcards_screen.dart';
import 'topic_detail_screen.dart';

/// Displays bookmarked heritage topics for rapid archival review.
class SavedTab extends StatelessWidget {
  const SavedTab({super.key, required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final saved = appState.bookmarkedTopics;
    final colors = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 880),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Saved Fieldnotes (${saved.length})',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 12),
                if (saved.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(28),
                      child: Column(
                        children: [
                          Icon(
                            Icons.bookmark_border,
                            size: 40,
                            color: colors.onSurfaceVariant,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'No bookmarked topics yet',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Tap the bookmark icon on any topic card in Explore to keep it handy here.',
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(color: colors.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  for (final topic in saved) ...[
                    TopicCard(
                      topic: topic,
                      isBookmarked: true,
                      isStudied: appState.isStudied(topic.id),
                      onToggleBookmark: () => appState.toggleBookmark(topic.id),
                      onRead: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => TopicDetailScreen(
                            appState: appState,
                            topic: topic,
                          ),
                        ),
                      ),
                      onFlashcards: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => FlashcardsScreen(
                            appState: appState,
                            topics: [topic],
                            deckTitle: '${topic.title} Deck',
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
