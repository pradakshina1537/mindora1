import 'package:material_ui/material_ui.dart';

import '../data/heritage_topic_data.dart';
import '../models/heritage_models.dart';
import '../providers/app_state.dart';
import '../theme/mindora_theme.dart';
import '../widgets/daily_spotlight_card.dart';
import '../widgets/topic_card.dart';
import 'flashcards_screen.dart';
import 'topic_detail_screen.dart';

/// Explore fieldbook screen uniting scattered heritage topics and facts via
/// live search, category and era filter chips, Saved/Studied pills,
/// [DailySpotlightCard], and a flashcards deck launcher.
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key, required this.appState});

  final AppState appState;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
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

  void _openTopicDetail(HeritageTopic topic) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TopicDetailScreen(
          appState: widget.appState,
          topic: topic,
        ),
      ),
    );
  }

  void _openFlashcardsDeck(List<HeritageTopic> topics, String title) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => FlashcardsScreen(
          appState: widget.appState,
          topics: topics,
          deckTitle: title,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = widget.appState;
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final theme = Theme.of(context);
        final colors = theme.colorScheme;
        final feedback = HeritageFeedbackColors.of(context);
        final spotlight = appState.spotlightTopic();
        final topics = appState.filteredTopics;
        final matchingFactCount = appState.filteredFacts.length;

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
                  onRead: () => _openTopicDetail(spotlight),
                  onFlashcards: () => _openFlashcardsDeck(
                    [spotlight],
                    '${spotlight.title} Deck',
                  ),
                ),
                const SizedBox(height: 14),
                Card(
                  color: colors.surfaceContainerLow,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: colors.primaryContainer,
                          child: Icon(
                            Icons.style_outlined,
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Flashcards Deck Launcher',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                'Study $matchingFactCount active facts • +15 XP completion bonus',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        FilledButton.tonal(
                          onPressed: topics.isEmpty
                              ? null
                              : () => _openFlashcardsDeck(
                                    topics,
                                    'Explore Deck (${topics.length} Topics)',
                                  ),
                          child: const Text('Launch Deck'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _searchController,
                  onChanged: appState.setSearchQuery,
                  decoration: InputDecoration(
                    hintText: 'Search topics, facts, examples, or eras...',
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
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilterChip(
                      avatar: const Icon(Icons.bookmark_outline, size: 16),
                      label: Text('Saved (${appState.bookmarks.length})'),
                      selected: appState.onlyBookmarked,
                      onSelected: appState.setOnlyBookmarked,
                    ),
                    FilterChip(
                      avatar: Icon(
                        Icons.check_circle_outline,
                        size: 16,
                        color: feedback.success,
                      ),
                      label: Text(
                        'Studied (${appState.studiedTopicIds.length})',
                      ),
                      selected: appState.onlyStudied,
                      onSelected: appState.setOnlyStudied,
                    ),
                    FilterChip(
                      avatar: const Icon(Icons.auto_stories_outlined, size: 16),
                      label: const Text('To Study'),
                      selected: appState.onlyUnstudied,
                      onSelected: appState.setOnlyUnstudied,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      ChoiceChip(
                        label: const Text('All Categories'),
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
                const SizedBox(height: 8),
                SizedBox(
                  height: 38,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      ChoiceChip(
                        label: const Text('All Eras'),
                        selected: appState.selectedEra == null,
                        onSelected: (_) => appState.setSelectedEra(null),
                      ),
                      const SizedBox(width: 8),
                      for (final era in AppState.eraBuckets) ...[
                        ChoiceChip(
                          label: Text(era),
                          selected: appState.selectedEra == era,
                          onSelected: (_) => appState.setSelectedEra(era),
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
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    if (appState.searchQuery.isNotEmpty ||
                        appState.selectedCategoryId != null ||
                        appState.selectedEra != null ||
                        appState.onlyBookmarked ||
                        appState.onlyStudied ||
                        appState.onlyUnstudied)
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
                          'No archival topics matched your active filters.',
                          style: theme.textTheme.bodyMedium?.copyWith(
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
                      onRead: () => _openTopicDetail(topic),
                      onFlashcards: () => _openFlashcardsDeck(
                        [topic],
                        '${topic.title} Deck',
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
      },
    );
  }
}
