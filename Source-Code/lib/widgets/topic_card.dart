import 'package:material_ui/material_ui.dart';

import '../models/heritage_models.dart';
import 'fieldbook_badges.dart';

/// Archival fieldbook card representing a single [HeritageTopic].
class TopicCard extends StatelessWidget {
  const TopicCard({
    super.key,
    required this.topic,
    required this.isBookmarked,
    required this.isStudied,
    required this.onToggleBookmark,
    required this.onRead,
    required this.onFlashcards,
  });

  final HeritageTopic topic;
  final bool isBookmarked;
  final bool isStudied;
  final VoidCallback onToggleBookmark;
  final VoidCallback onRead;
  final VoidCallback onFlashcards;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      color: colors.surfaceContainerLowest,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      ArchivalMetaBadge(
                        icon: Icons.public_outlined,
                        label: topic.region,
                      ),
                      ArchivalMetaBadge(
                        icon: Icons.schedule_outlined,
                        label: topic.era,
                      ),
                      if (isStudied) const StudiedCheckBadge(),
                    ],
                  ),
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  tooltip:
                      isBookmarked ? 'Remove bookmark' : 'Bookmark topic',
                  onPressed: onToggleBookmark,
                  icon: Icon(
                    isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                    color: isBookmarked ? colors.primary : colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              topic.title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.onSurface,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              topic.summary,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(
                  Icons.layers_outlined,
                  size: 14,
                  color: colors.primary,
                ),
                const SizedBox(width: 5),
                Text(
                  '${topic.facts.length} learning facts',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            FieldbookActionRow(
              onRead: onRead,
              onFlashcards: onFlashcards,
            ),
          ],
        ),
      ),
    );
  }
}
