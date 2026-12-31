import 'package:material_ui/material_ui.dart';

import '../models/quiz_models.dart';
import '../providers/app_state.dart';
import '../services/quiz_engine.dart';
import '../theme/mindora_theme.dart';
import 'quiz_runner_screen.dart';

/// Displays quiz results with final score, accuracy percentage, itemized XP
/// earned, formatted duration, personal best comparison, expandable answer
/// review tiles, and a Retry Missed Questions action.
class QuizResultScreen extends StatelessWidget {
  const QuizResultScreen({
    super.key,
    required this.appState,
    required this.result,
    required this.questions,
    required this.previousBestScore,
    this.title = 'Quiz Results',
  });

  final AppState appState;
  final QuizSessionResult result;
  final List<QuizQuestion> questions;
  final int previousBestScore;
  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final feedback = HeritageFeedbackColors.of(context);
    final attempt = result.attempt;
    final xp = result.xpBreakdown;
    final isNewBest = attempt.scorePoints > previousBestScore &&
        attempt.scorePoints > 0;
    final bestReference = isNewBest ? attempt.scorePoints : previousBestScore;
    final missedQuestions = questions
        .where((q) => attempt.mistakenQuestionIds.contains(q.id))
        .toList(growable: false);

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 740),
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
                      padding: const EdgeInsets.all(22),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundColor: attempt.accuracyPercent >= 70
                                ? feedback.successContainer
                                : colors.primaryContainer,
                            child: Icon(
                              isNewBest
                                  ? Icons.workspace_premium_outlined
                                  : Icons.emoji_events_outlined,
                              size: 32,
                              color: attempt.accuracyPercent >= 70
                                  ? feedback.success
                                  : colors.primary,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            '${attempt.scorePoints} pts',
                            style: theme.textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${attempt.correctAnswers} of ${attempt.totalQuestions} correct (${attempt.accuracyPercent}%)',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            alignment: WrapAlignment.center,
                            children: [
                              Chip(
                                avatar: const Icon(Icons.timer_outlined, size: 16),
                                label: Text(
                                  appState.quizEngine
                                      .formatDuration(attempt.durationSeconds),
                                ),
                              ),
                              Chip(
                                avatar: const Icon(Icons.bolt, size: 16),
                                label: Text(
                                  'Best streak: ${result.maxAnswerStreak}',
                                ),
                              ),
                              Chip(
                                avatar: Icon(
                                  isNewBest
                                      ? Icons.trending_up
                                      : Icons.flag_outlined,
                                  size: 16,
                                  color: isNewBest ? feedback.success : null,
                                ),
                                label: Text(
                                  isNewBest
                                      ? 'New Personal Best! (prev $previousBestScore)'
                                      : 'Personal Best: $bestReference pts',
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Itemized XP Earned (+${xp.totalXp} XP)',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 10),
                          _XpLineRow(label: 'Base Score XP', value: xp.baseScoreXp),
                          _XpLineRow(label: 'Accuracy Bonus', value: xp.accuracyBonusXp),
                          _XpLineRow(label: 'Streak Bonus', value: xp.streakBonusXp),
                          _XpLineRow(label: 'Mode Bonus', value: xp.modeBonusXp),
                          _XpLineRow(label: 'Difficulty Bonus', value: xp.difficultyBonusXp),
                          const Divider(),
                          _XpLineRow(
                            label: 'Total XP Earned',
                            value: xp.totalXp,
                            bold: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Answer Review (${questions.length})',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  for (var i = 0; i < questions.length; i++) ...[
                    _AnswerReviewTile(
                      index: i,
                      question: questions[i],
                      selectedOptionIndex:
                          attempt.answersByQuestionId[questions[i].id],
                    ),
                    const SizedBox(height: 8),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Material(
          color: colors.surfaceContainerLowest,
          shape: Border(top: BorderSide(color: colors.outlineVariant)),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            child: Row(
              children: [
                if (missedQuestions.isNotEmpty) ...[
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute<void>(
                            builder: (_) => QuizRunnerScreen(
                              appState: appState,
                              questions: missedQuestions,
                              mode: QuizMode.mistakeReview,
                              difficulty: attempt.difficulty,
                              categoryId: attempt.categoryId,
                              topicId: attempt.topicId,
                              title: 'Retry Missed (${missedQuestions.length})',
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.refresh),
                      label: Text('Retry Missed (${missedQuestions.length})'),
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
                Expanded(
                  child: FilledButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Done'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _XpLineRow extends StatelessWidget {
  const _XpLineRow({
    required this.label,
    required this.value,
    this.bold = false,
  });

  final String label;
  final int value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
        );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(child: Text(label, style: style)),
          Text('+$value XP', style: style),
        ],
      ),
    );
  }
}

class _AnswerReviewTile extends StatelessWidget {
  const _AnswerReviewTile({
    required this.index,
    required this.question,
    required this.selectedOptionIndex,
  });

  final int index;
  final QuizQuestion question;
  final int? selectedOptionIndex;

  @override
  Widget build(BuildContext context) {
    final feedback = HeritageFeedbackColors.of(context);
    final isCorrect = question.isCorrectSelection(selectedOptionIndex);
    final selectedText = (selectedOptionIndex != null &&
            selectedOptionIndex! >= 0 &&
            selectedOptionIndex! < question.options.length)
        ? question.options[selectedOptionIndex!]
        : 'No answer / Timed out';

    return Card(
      child: ExpansionTile(
        leading: Icon(
          isCorrect ? Icons.check_circle_outline : Icons.cancel_outlined,
          color: isCorrect ? feedback.success : feedback.danger,
        ),
        title: Text(
          'Q${index + 1}: ${question.prompt}',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          isCorrect ? 'Correct' : 'Missed • Tap to review',
          style: TextStyle(
            color: isCorrect ? feedback.success : feedback.danger,
            fontWeight: FontWeight.w600,
          ),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Your Answer: $selectedText'),
                if (!isCorrect) ...[
                  const SizedBox(height: 4),
                  Text(
                    'Correct Answer: ${question.correctOptionText}',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ],
                const SizedBox(height: 8),
                Text(question.explanation),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
