import 'package:material_ui/material_ui.dart';

import '../data/heritage_topic_data.dart';
import '../providers/app_state.dart';
import '../theme/mindora_theme.dart';
import '../widgets/category_mastery_card.dart';
import '../widgets/score_trend_chart.dart';

/// Progress analytics screen combining summary metric cards, a 10-attempt
/// [ScoreTrendChart], per-category [CategoryMasteryCard]s, and recent history.
class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key, required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final theme = Theme.of(context);
        final colors = theme.colorScheme;
        final feedback = HeritageFeedbackColors.of(context);
        final mastery = appState.categoryMasteryPercentages;
        final delta = appState.latestAttemptDelta();
        final recentAttempts = List.of(appState.quizAttempts)
          ..sort((a, b) => b.completedAt.compareTo(a.completedAt));

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 880),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Study Progress',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount:
                          MediaQuery.sizeOf(context).width >= 600 ? 4 : 2,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 1.55,
                      children: [
                        _SummaryMetricCard(
                          icon: Icons.bolt,
                          label: 'Total XP',
                          value: '${appState.xp}',
                          accent: colors.primary,
                        ),
                        _SummaryMetricCard(
                          icon: Icons.local_fire_department_outlined,
                          label: 'Streak',
                          value: '${appState.streak.currentDays}d',
                          accent: feedback.warning,
                        ),
                        _SummaryMetricCard(
                          icon: Icons.menu_book_outlined,
                          label: 'Studied',
                          value:
                              '${appState.studiedTopicIds.length}/${HeritageTopicData.topics.length}',
                          accent: feedback.success,
                        ),
                        _SummaryMetricCard(
                          icon: Icons.track_changes,
                          label: 'Accuracy',
                          value:
                              '${appState.overallAccuracyPercent.toStringAsFixed(0)}%',
                          accent: feedback.info,
                        ),
                      ],
                    ),
                    if (delta != null) ...[
                      const SizedBox(height: 10),
                      Card(
                        color: delta.isImproved
                            ? feedback.successContainer
                            : colors.surfaceContainerLow,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                delta.isImproved
                                    ? Icons.trending_up
                                    : Icons.trending_flat,
                                color: delta.isImproved
                                    ? feedback.success
                                    : colors.onSurfaceVariant,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Latest attempt delta: ${delta.accuracyDeltaPercent >= 0 ? '+' : ''}${delta.accuracyDeltaPercent.toStringAsFixed(1)}% accuracy (${delta.scoreDelta >= 0 ? '+' : ''}${delta.scoreDelta} pts)',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 14),
                    ScoreTrendChart(
                      attempts: appState.quizAttempts,
                      maxPoints: 10,
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'Category Mastery',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 10),
                    for (final category in HeritageTopicData.categories) ...[
                      CategoryMasteryCard(
                        category: category,
                        masteryPercent: mastery[category.id] ?? 0.0,
                        studiedCount:
                            appState.studiedCountForCategory(category.id),
                        totalCount: appState.totalCountForCategory(category.id),
                      ),
                      const SizedBox(height: 8),
                    ],
                    const SizedBox(height: 16),
                    Text(
                      'Recent Quiz History (${recentAttempts.length})',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (recentAttempts.isEmpty)
                      const Card(
                        child: Padding(
                          padding: EdgeInsets.all(16),
                          child: Text('No quiz attempts recorded yet.'),
                        ),
                      )
                    else
                      for (final attempt in recentAttempts.take(8)) ...[
                        Card(
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: colors.primaryContainer,
                              child: Text('${attempt.accuracyPercent}%'),
                            ),
                            title: Text(
                              '${attempt.mode.label} • ${attempt.difficulty.label}',
                            ),
                            subtitle: Text(
                              '${attempt.correctAnswers}/${attempt.totalQuestions} correct • ${appState.quizEngine.formatDuration(attempt.durationSeconds)}',
                            ),
                            trailing: Text(
                              '${attempt.scorePoints} pts',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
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

class _SummaryMetricCard extends StatelessWidget {
  const _SummaryMetricCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.accent,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: theme.colorScheme.surfaceContainerLowest,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20, color: accent),
            const Spacer(),
            Text(
              value,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
