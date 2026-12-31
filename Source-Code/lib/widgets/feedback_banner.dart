import 'package:material_ui/material_ui.dart';

import '../theme/mindora_theme.dart';

/// Visual feedback states supported by [FeedbackBanner].
enum FeedbackBannerStatus {
  correct,
  incorrect,
  timedOut,
}

/// Theme-adaptive archival feedback banner showing color-coded status headers,
/// optional correct-answer reveals, and educational explanations.
class FeedbackBanner extends StatelessWidget {
  const FeedbackBanner({
    super.key,
    required this.status,
    required this.explanation,
    this.correctAnswer,
    this.historicalContext,
  });

  final FeedbackBannerStatus status;
  final String explanation;
  final String? correctAnswer;
  final String? historicalContext;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final feedback = HeritageFeedbackColors.of(context);

    final (IconData icon, String title, Color accent, Color container) =
        switch (status) {
      FeedbackBannerStatus.correct => (
          Icons.check_circle_outline,
          'Correct Answer',
          feedback.success,
          feedback.successContainer,
        ),
      FeedbackBannerStatus.incorrect => (
          Icons.cancel_outlined,
          'Incorrect Answer',
          feedback.danger,
          feedback.dangerContainer,
        ),
      FeedbackBannerStatus.timedOut => (
          Icons.timer_off_outlined,
          'Time Expired',
          feedback.warning,
          feedback.warningContainer,
        ),
    };

    final showAnswerReveal =
        status != FeedbackBannerStatus.correct &&
        (correctAnswer?.trim().isNotEmpty ?? false);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: accent.withValues(alpha: 0.55),
          width: 1.4,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: container,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Icon(icon, size: 20, color: accent),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: accent,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (showAnswerReveal) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: colors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: colors.outlineVariant),
                    ),
                    child: Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          'Correct Answer: ',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurface,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          correctAnswer!,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
                Text(
                  explanation,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurface,
                    height: 1.45,
                  ),
                ),
                if (historicalContext?.trim().isNotEmpty ?? false) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Historical Context: ${historicalContext!}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                      height: 1.4,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
