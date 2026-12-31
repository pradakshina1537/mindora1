import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/quiz_models.dart';
import '../providers/app_state.dart';
import '../theme/mindora_theme.dart';
import '../widgets/topic_card.dart';
import 'flashcards_screen.dart';
import 'quiz_runner_screen.dart';
import 'topic_detail_screen.dart';

/// Saved & Settings screen uniting active profile summary, bookmarked topics,
/// mistake bank review & flashcard launchers, theme mode switcher,
/// per-question timer selector, study summary export, sign out, and reset.
class SavedSettingsScreen extends StatelessWidget {
  const SavedSettingsScreen({super.key, required this.appState});

  final AppState appState;

  void _launchMistakeReview(BuildContext context) {
    final pool = appState.quizEngine.filterQuestions(
      mode: QuizMode.mistakeReview,
      mistakeBankIds: appState.unresolvedMistakeIds,
      shuffle: true,
    );
    if (pool.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No unresolved mistakes to review!')),
      );
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => QuizRunnerScreen(
          appState: appState,
          questions: pool,
          mode: QuizMode.mistakeReview,
          difficulty: QuizDifficulty.medium,
          title: 'Mistake Bank Review',
        ),
      ),
    );
  }

  void _launchSavedFlashcards(BuildContext context) {
    final saved = appState.bookmarkedTopics;
    if (saved.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Bookmark a topic first to study saved cards.')),
      );
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => FlashcardsScreen(
          appState: appState,
          topics: saved,
          deckTitle: 'Saved Fieldnotes Deck',
        ),
      ),
    );
  }

  Future<void> _copyStudySummary(BuildContext context) async {
    final summary = appState.buildStudySummaryExport();
    await Clipboard.setData(ClipboardData(text: summary));
    if (!context.mounted) return;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Study Summary Copied'),
        content: SelectableText(summary),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmResetProgress(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Reset Study Progress?'),
        content: const Text(
          'This clears bookmarks, studied topics, personal notes, quiz attempts, mistakes, XP, and streaks for the active profile.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: FilledButton.styleFrom(
              backgroundColor: HeritageFeedbackColors.of(dialogContext).danger,
            ),
            child: const Text('Reset Progress'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await appState.resetActiveProgress();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Active learner progress reset.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final theme = Theme.of(context);
        final colors = theme.colorScheme;
        final feedback = HeritageFeedbackColors.of(context);
        final profile = appState.activeProfile;
        final saved = appState.bookmarkedTopics;
        final mistakeCount = appState.unresolvedMistakeIds.length;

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
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 24,
                              backgroundColor: colors.primaryContainer,
                              child: Icon(
                                profile?.isGuest ?? true
                                    ? Icons.explore_outlined
                                    : Icons.person_outline,
                                color: colors.onPrimaryContainer,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    profile?.displayName ?? 'Guest Explorer',
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(fontWeight: FontWeight.w800),
                                  ),
                                  Text(
                                    '${appState.scholarRankTitle} • ${appState.xp} XP • ${profile?.isGuest ?? true ? 'Guest Mode' : (profile!.hasPinProtection ? 'PIN Protected' : 'Local Scholar')}',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: colors.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            OutlinedButton.icon(
                              onPressed: appState.signOut,
                              icon: const Icon(Icons.logout, size: 18),
                              label: const Text('Sign Out'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.tonalIcon(
                            onPressed: () => _launchMistakeReview(context),
                            icon: const Icon(Icons.auto_fix_high_outlined),
                            label: Text('Mistake Bank ($mistakeCount)'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: FilledButton.tonalIcon(
                            onPressed: () => _launchSavedFlashcards(context),
                            icon: const Icon(Icons.style_outlined),
                            label: Text('Saved Deck (${saved.length})'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'Appearance & Timer',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Theme Mode',
                              style: theme.textTheme.labelLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            SegmentedButton<ThemeMode>(
                              segments: const [
                                ButtonSegment(
                                  value: ThemeMode.system,
                                  label: Text('System'),
                                  icon: Icon(Icons.brightness_auto_outlined),
                                ),
                                ButtonSegment(
                                  value: ThemeMode.light,
                                  label: Text('Light'),
                                  icon: Icon(Icons.light_mode_outlined),
                                ),
                                ButtonSegment(
                                  value: ThemeMode.dark,
                                  label: Text('Dark'),
                                  icon: Icon(Icons.dark_mode_outlined),
                                ),
                              ],
                              selected: <ThemeMode>{appState.themeMode},
                              onSelectionChanged: (selection) {
                                if (selection.isNotEmpty) {
                                  appState.setThemeMode(selection.first);
                                }
                              },
                            ),
                            const SizedBox(height: 14),
                            Text(
                              'Per-Question Timed Mode Limit',
                              style: theme.textTheme.labelLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              children: [
                                for (final seconds in const [15, 30, 45, 60])
                                  ChoiceChip(
                                    label: Text('${seconds}s'),
                                    selected: appState.timerSeconds == seconds,
                                    onSelected: (_) =>
                                        appState.setTimerSeconds(seconds),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => _copyStudySummary(context),
                            icon: const Icon(Icons.copy_all_outlined),
                            label: const Text('Export Summary'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => _confirmResetProgress(context),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: feedback.danger,
                            ),
                            icon: const Icon(Icons.restart_alt),
                            label: const Text('Reset Progress'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'Bookmarked Topics (${saved.length})',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 10),
                    if (saved.isEmpty)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Center(
                            child: Text(
                              'Bookmark topics in Explore to collect them here.',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ),
                      )
                    else
                      for (final topic in saved) ...[
                        TopicCard(
                          topic: topic,
                          isBookmarked: true,
                          isStudied: appState.isStudied(topic.id),
                          onToggleBookmark: () =>
                              appState.toggleBookmark(topic.id),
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
      },
    );
  }
}
