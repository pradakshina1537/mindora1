import 'package:material_ui/material_ui.dart';

import '../theme/mindora_theme.dart';

/// Compact archival pill badge for region, era, and studied status.
class ArchivalMetaBadge extends StatelessWidget {
  const ArchivalMetaBadge({
    super.key,
    required this.icon,
    required this.label,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
  });

  final IconData icon;
  final String label;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final bg = backgroundColor ?? colors.surfaceContainer;
    final fg = foregroundColor ?? colors.onSurfaceVariant;
    final border = borderColor ?? colors.outlineVariant;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: fg),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: fg,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Studied completion checkmark badge using [HeritageFeedbackColors.success].
class StudiedCheckBadge extends StatelessWidget {
  const StudiedCheckBadge({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final feedback = HeritageFeedbackColors.of(context);
    return ArchivalMetaBadge(
      icon: Icons.check_circle,
      label: compact ? 'Done' : 'Studied',
      backgroundColor: feedback.successContainer,
      foregroundColor: feedback.success,
      borderColor: feedback.success.withValues(alpha: 0.35),
    );
  }
}

/// Balanced side-by-side Read and Flashcards action bar for archival cards.
class FieldbookActionRow extends StatelessWidget {
  const FieldbookActionRow({
    super.key,
    required this.onRead,
    required this.onFlashcards,
  });

  final VoidCallback onRead;
  final VoidCallback onFlashcards;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: onRead,
            icon: const Icon(Icons.menu_book_outlined, size: 18),
            label: const Text('Read'),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: FilledButton.icon(
            onPressed: onFlashcards,
            icon: const Icon(Icons.style_outlined, size: 18),
            label: const Text('Flashcards'),
          ),
        ),
      ],
    );
  }
}
