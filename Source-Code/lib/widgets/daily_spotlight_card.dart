import 'package:material_ui/material_ui.dart';

import '../models/heritage_models.dart';
import '../theme/mindora_theme.dart';
import 'fieldbook_badges.dart';

/// Archival fieldbook spotlight card highlighting a curated daily heritage topic.
class DailySpotlightCard extends StatelessWidget {
  const DailySpotlightCard({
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
    final feedback = HeritageFeedbackColors.of(context);

    final previewFact = topic.facts.isNotEmpty
        ? topic.facts.first.factText
        : topic.factText;

    return Card(
      color: colors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(
          color: feedback.goldAccent.withValues(alpha: 0.55),
          width: 1.4,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: colors.tertiaryContainer,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.auto_awesome,
                        size: 14,
                        color: feedback.goldAccent,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'DAILY SPOTLIGHT',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colors.onTertiaryContainer,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                if (isStudied) ...[
                  const StudiedCheckBadge(),
                  const SizedBox(width: 6),
                ],
                IconButton(
                  tooltip:
                      isBookmarked ? 'Remove bookmark' : 'Bookmark spotlight',
                  onPressed: onToggleBookmark,
                  icon: Icon(
                    isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                    color: isBookmarked ? colors.primary : colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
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
              ],
            ),
            const SizedBox(height: 14),
            Text(
              topic.title,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: colors.onSurface,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              topic.summary,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
                height: 1.4,
              ),
            ),
            if (previewFact.isNotEmpty) ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(14),
                  border: Border(
                    left: BorderSide(
                      color: feedback.goldAccent,
                      width: 3,
                    ),
                  ),
                ),
                child: Text(
                  previewFact,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurface,
                    height: 1.45,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 16),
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
