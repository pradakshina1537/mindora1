import 'package:material_ui/material_ui.dart';

import '../models/profile_models.dart';
import '../providers/app_state.dart';
import '../theme/mindora_theme.dart';

/// Scoreboard screen presenting learner XP & rank progress, segmented offline
/// leaderboard (XP / Accuracy / Quizzes), top quiz runs, and heritage badges.
class ScoreboardScreen extends StatefulWidget {
  const ScoreboardScreen({super.key, required this.appState});

  final AppState appState;

  @override
  State<ScoreboardScreen> createState() => _ScoreboardScreenState();
}

class _ScoreboardScreenState extends State<ScoreboardScreen> {
  LeaderboardSort _sortBy = LeaderboardSort.xp;

  @override
  Widget build(BuildContext context) {
    final appState = widget.appState;
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final theme = Theme.of(context);
        final colors = theme.colorScheme;
        final feedback = HeritageFeedbackColors.of(context);
        final entries = appState.getLeaderboard(sortBy: _sortBy);
        final badges = appState.badges;
        final topRuns = List.of(appState.quizAttempts)
          ..sort((a, b) => b.scorePoints.compareTo(a.scorePoints));

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 880),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Card(
                      color: colors.surfaceContainerLowest,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                        side: BorderSide(
                          color: feedback.goldAccent.withValues(alpha: 0.5),
                          width: 1.4,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: colors.tertiaryContainer,
                                  child: Icon(
                                    Icons.workspace_premium_outlined,
                                    color: feedback.goldAccent,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        appState.scholarRankTitle,
                                        style: theme.textTheme.titleMedium
                                            ?.copyWith(
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      Text(
                                        '${appState.xp} / ${appState.nextRankXp} XP to next rank',
                                        style: theme.textTheme.bodySmall
                                            ?.copyWith(
                                          color: colors.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Text(
                                  '${appState.xp} XP',
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    color: colors.primary,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                minHeight: 8,
                                value: appState.rankProgress,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'Scholar Leaderboard',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SegmentedButton<LeaderboardSort>(
                      segments: const [
                        ButtonSegment(
                          value: LeaderboardSort.xp,
                          label: Text('XP'),
                          icon: Icon(Icons.bolt),
                        ),
                        ButtonSegment(
                          value: LeaderboardSort.accuracy,
                          label: Text('Accuracy'),
                          icon: Icon(Icons.track_changes),
                        ),
                        ButtonSegment(
                          value: LeaderboardSort.quizzes,
                          label: Text('Quizzes'),
                          icon: Icon(Icons.quiz_outlined),
                        ),
                      ],
                      selected: <LeaderboardSort>{_sortBy},
                      onSelectionChanged: (selection) {
                        if (selection.isNotEmpty) {
                          setState(() => _sortBy = selection.first);
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    for (var i = 0; i < entries.length; i++) ...[
                      _LeaderboardRowCard(
                        rank: i + 1,
                        entry: entries[i],
                        isActiveUser:
                            entries[i].learnerId == appState.activeProfile?.id,
                      ),
                      const SizedBox(height: 8),
                    ],
                    const SizedBox(height: 16),
                    Text(
                      'Top Runs History',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (topRuns.isEmpty)
                      const Card(
                        child: Padding(
                          padding: EdgeInsets.all(16),
                          child: Text(
                            'No quiz runs recorded yet. Complete a quiz to set your benchmark!',
                          ),
                        ),
                      )
                    else
                      for (final run in topRuns.take(5)) ...[
                        Card(
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: colors.primaryContainer,
                              child: Text('${run.accuracyPercent}%'),
                            ),
                            title: Text(
                              '${run.mode.label} • ${run.difficulty.label}',
                            ),
                            subtitle: Text(
                              '${run.correctAnswers}/${run.totalQuestions} correct • ${appState.quizEngine.formatDuration(run.durationSeconds)}',
                            ),
                            trailing: Text(
                              '${run.scorePoints} pts',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    const SizedBox(height: 16),
                    Text(
                      'Heritage Badges (${badges.where((b) => b.isUnlocked).length}/${badges.length})',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 10),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: badges.length,
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 230,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 1.05,
                      ),
                      itemBuilder: (context, index) =>
                          _BadgeGridCard(badge: badges[index]),
                    ),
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

class _LeaderboardRowCard extends StatelessWidget {
  const _LeaderboardRowCard({
    required this.rank,
    required this.entry,
    required this.isActiveUser,
  });

  final int rank;
  final ScoreboardEntry entry;
  final bool isActiveUser;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final feedback = HeritageFeedbackColors.of(context);

    return Card(
      color: isActiveUser
          ? colors.primaryContainer.withValues(alpha: 0.45)
          : colors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: isActiveUser
              ? colors.primary
              : (rank <= 3
                  ? feedback.goldAccent.withValues(alpha: 0.45)
                  : colors.outlineVariant),
        ),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: rank <= 3
              ? colors.tertiaryContainer
              : colors.surfaceContainerHigh,
          child: Text(
            '#$rank',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: rank <= 3 ? feedback.goldAccent : colors.onSurface,
            ),
          ),
        ),
        title: Text(
          isActiveUser ? '${entry.displayName} (You)' : entry.displayName,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          '${entry.accuracyPercent.toStringAsFixed(1)}% accuracy • ${entry.quizzesCompleted} quizzes • ${entry.streakDays}d streak',
        ),
        trailing: Text(
          '${entry.score} XP',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w800,
            color: colors.primary,
          ),
        ),
      ),
    );
  }
}

class _BadgeGridCard extends StatelessWidget {
  const _BadgeGridCard({required this.badge});

  final HeritageBadge badge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final feedback = HeritageFeedbackColors.of(context);
    final unlocked = badge.isUnlocked;

    return Card(
      color: unlocked ? colors.surfaceContainerLowest : colors.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: unlocked
              ? feedback.goldAccent.withValues(alpha: 0.6)
              : colors.outlineVariant,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: unlocked
                  ? feedback.successContainer
                  : colors.surfaceContainerHigh,
              child: Icon(
                unlocked ? Icons.military_tech : Icons.lock_outline,
                color: unlocked ? feedback.success : colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              badge.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: unlocked ? colors.onSurface : colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              badge.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
