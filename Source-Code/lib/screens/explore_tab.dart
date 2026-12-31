import 'package:material_ui/material_ui.dart';

import '../data/heritage_topic_data.dart';
import '../models/heritage_models.dart';
import '../providers/app_state.dart';
import '../theme/mindora_theme.dart';
import '../widgets/daily_spotlight_card.dart';
import '../widgets/topic_card.dart';

/// Explore fieldbook tab displaying Daily Spotlight, live fact search,
/// category chips, and curated heritage [TopicCard] items.
class ExploreTab extends StatefulWidget {
  const ExploreTab({super.key, required this.appState});

  final AppState appState;

  @override
  State<ExploreTab> createState() => _ExploreTabState();
}

class _ExploreTabState extends State<ExploreTab> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.appState.searchQuery);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = widget.appState;
    final colors = Theme.of(context).colorScheme;
    final spotlight = appState.spotlightTopic();
    final topics = appState.filteredTopics;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 880),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DailySpotlightCard(
                  topic: spotlight,
                  isBookmarked: appState.isBookmarked(spotlight.id),
                  isStudied: appState.isStudied(spotlight.id),
                  onToggleBookmark: () => appState.toggleBookmark(spotlight.id),
                  onRead: () => showTopicReaderSheet(context, appState, spotlight),
                  onFlashcards: () =>
                      showTopicFlashcardsSheet(context, appState, spotlight),
                ),
                const SizedBox(height: 18),
                TextField(
                  controller: _searchController,
                  onChanged: appState.setSearchQuery,
                  decoration: InputDecoration(
                    hintText: 'Search topics, facts, regions, or eras...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: appState.searchQuery.isNotEmpty
                        ? IconButton(
                            tooltip: 'Clear search',
                            onPressed: () {
                              _searchController.clear();
                              appState.setSearchQuery('');
                            },
                            icon: const Icon(Icons.close),
                          )
                        : null,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      ChoiceChip(
                        label: const Text('All'),
                        selected: appState.selectedCategoryId == null,
                        onSelected: (_) => appState.setSelectedCategory(null),
                      ),
                      const SizedBox(width: 8),
                      for (final category in HeritageTopicData.categories) ...[
                        ChoiceChip(
                          label: Text(category.title),
                          selected: appState.selectedCategoryId == category.id,
                          onSelected: (_) =>
                              appState.setSelectedCategory(category.id),
                        ),
                        const SizedBox(width: 8),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Text(
                      'Fieldbook Archive (${topics.length})',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const Spacer(),
                    if (appState.searchQuery.isNotEmpty ||
                        appState.selectedCategoryId != null)
                      TextButton(
                        onPressed: () {
                          _searchController.clear();
                          appState.clearFilters();
                        },
                        child: const Text('Reset'),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                if (topics.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Center(
                        child: Text(
                          'No archival topics matched your filter.',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                        ),
                      ),
                    ),
                  )
                else
                  for (final topic in topics) ...[
                    TopicCard(
                      topic: topic,
                      isBookmarked: appState.isBookmarked(topic.id),
                      isStudied: appState.isStudied(topic.id),
                      onToggleBookmark: () => appState.toggleBookmark(topic.id),
                      onRead: () =>
                          showTopicReaderSheet(context, appState, topic),
                      onFlashcards: () =>
                          showTopicFlashcardsSheet(context, appState, topic),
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

/// Opens an archival fact reader sheet with personal study notes.
Future<void> showTopicReaderSheet(
  BuildContext context,
  AppState appState,
  HeritageTopic topic,
) {
  final noteController = TextEditingController(
    text: appState.noteForTopic(topic.id),
  );
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (sheetContext) {
      final colors = Theme.of(sheetContext).colorScheme;
      final feedback = HeritageFeedbackColors.of(sheetContext);
      return DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.8,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (context, scrollController) => ListView(
          controller: scrollController,
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              topic.title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 6),
            Text(
              '${topic.region} • ${topic.era}',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: colors.primary,
                  ),
            ),
            const SizedBox(height: 12),
            Text(topic.summary),
            const SizedBox(height: 16),
            for (final fact in topic.facts) ...[
              Card(
                color: colors.surfaceContainerLow,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        fact.title,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      const SizedBox(height: 6),
                      Text(fact.factText),
                      const SizedBox(height: 6),
                      Text(
                        'Example: ${fact.example}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Context: ${fact.historicalContext}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
            TextField(
              controller: noteController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Personal archival note',
                hintText: 'Capture a personal insight or memory cue...',
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () async {
                      await appState.saveTopicNote(
                        topic.id,
                        noteController.text,
                      );
                      if (sheetContext.mounted) Navigator.pop(sheetContext);
                    },
                    child: const Text('Save Note'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () async {
                      await appState.markTopicStudied(topic.id);
                      if (sheetContext.mounted) Navigator.pop(sheetContext);
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: feedback.success,
                      foregroundColor: feedback.onSuccess,
                    ),
                    icon: const Icon(Icons.check_circle_outline),
                    label: const Text('Mark Studied'),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}

/// Opens a quick interactive flashcard dialog for a [HeritageTopic].
Future<void> showTopicFlashcardsSheet(
  BuildContext context,
  AppState appState,
  HeritageTopic topic,
) {
  var index = 0;
  var showBack = false;

  return showDialog<void>(
    context: context,
    builder: (dialogContext) => StatefulBuilder(
      builder: (context, setDialogState) {
        final facts = topic.facts;
        final currentFact = facts.isNotEmpty ? facts[index] : null;
        return AlertDialog(
          title: Text('${topic.title} Flashcards'),
          content: SizedBox(
            width: 380,
            child: currentFact == null
                ? Text(topic.factText)
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Card ${index + 1} of ${facts.length}',
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      const SizedBox(height: 10),
                      InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () =>
                            setDialogState(() => showBack = !showBack),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Theme.of(context)
                                .colorScheme
                                .surfaceContainerLow,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(
                            showBack
                                ? '${currentFact.factText}\n\nExample: ${currentFact.example}'
                                : '${currentFact.title}\n\n(Tap card to reveal fact)',
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
          actions: [
            if (facts.length > 1)
              TextButton(
                onPressed: () => setDialogState(() {
                  index = (index + 1) % facts.length;
                  showBack = false;
                }),
                child: const Text('Next Card'),
              ),
            FilledButton(
              onPressed: () async {
                await appState.markTopicStudied(topic.id);
                if (dialogContext.mounted) Navigator.pop(dialogContext);
              },
              child: const Text('Done'),
            ),
          ],
        );
      },
    ),
  );
}
