import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/quiz_models.dart';
import '../providers/app_state.dart';
import '../theme/mindora_theme.dart';
import '../widgets/feedback_banner.dart';
import 'quiz_result_screen.dart';

/// Interactive quiz runner screen with progress bar, live answer-streak badge,
/// optional per-question countdown timer, collapsible clue toggle,
/// [FeedbackBanner], and a pinned Next / View Results action bar.
class QuizRunnerScreen extends StatefulWidget {
  const QuizRunnerScreen({
    super.key,
    required this.appState,
    required this.questions,
    required this.mode,
    required this.difficulty,
    this.categoryId = '',
    this.topicId = '',
    this.title = 'Heritage Quiz',
    this.perQuestionSeconds,
  });

  final AppState appState;
  final List<QuizQuestion> questions;
  final QuizMode mode;
  final QuizDifficulty difficulty;
  final String categoryId;
  final String topicId;
  final String title;
  final int? perQuestionSeconds;

  @override
  State<QuizRunnerScreen> createState() => _QuizRunnerScreenState();
}

class _QuizRunnerScreenState extends State<QuizRunnerScreen> {
  int _index = 0;
  int? _selectedOptionIndex;
  bool _timedOutCurrent = false;
  bool _showClue = false;
  int _liveStreak = 0;
  int _totalElapsedSeconds = 0;
  late int _questionRemainingSeconds;
  Timer? _timer;
  bool _submitting = false;
  final Map<String, int> _answersByQuestionId = <String, int>{};

  int get _questionTimerDuration =>
      widget.perQuestionSeconds ?? widget.appState.timerSeconds;

  @override
  void initState() {
    super.initState();
    _questionRemainingSeconds = _questionTimerDuration;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _submitting) return;
      setState(() {
        _totalElapsedSeconds++;
        if (widget.mode == QuizMode.timed &&
            _selectedOptionIndex == null &&
            !_timedOutCurrent) {
          if (_questionRemainingSeconds > 0) {
            _questionRemainingSeconds--;
          }
          if (_questionRemainingSeconds == 0) {
            _timedOutCurrent = true;
            _liveStreak = 0;
          }
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _selectOption(int optionIndex) {
    if (_selectedOptionIndex != null || _timedOutCurrent) return;
    final current = widget.questions[_index];
    final isCorrect = current.isCorrectSelection(optionIndex);
    setState(() {
      _selectedOptionIndex = optionIndex;
      _answersByQuestionId[current.id] = optionIndex;
      _liveStreak = widget.appState.quizEngine
          .updateAnswerStreak(_liveStreak, isCorrect: isCorrect);
    });
  }

  Future<void> _onNextOrResults() async {
    if (_index < widget.questions.length - 1) {
      setState(() {
        _index++;
        _selectedOptionIndex = null;
        _timedOutCurrent = false;
        _showClue = false;
        _questionRemainingSeconds = _questionTimerDuration;
      });
      return;
    }

    setState(() => _submitting = true);
    _timer?.cancel();
    final previousBest = widget.appState.personalBestScore;
    final result = await widget.appState.submitQuizAttempt(
      categoryId: widget.categoryId,
      topicId: widget.topicId,
      mode: widget.mode,
      difficulty: widget.difficulty,
      questions: widget.questions,
      answersByQuestionId: _answersByQuestionId,
      durationSeconds: _totalElapsedSeconds,
      timeLimitSeconds:
          widget.mode == QuizMode.timed ? _questionTimerDuration : null,
    );

    if (!mounted || result == null) return;
    await Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => QuizResultScreen(
          appState: widget.appState,
          result: result,
          questions: widget.questions,
          previousBestScore: previousBest,
          title: '${widget.title} • Results',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final feedback = HeritageFeedbackColors.of(context);
    final engine = widget.appState.quizEngine;

    if (widget.questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text('No matching questions available for this quiz.'),
          ),
        ),
      );
    }

    final current = widget.questions[_index];
    final answered = _selectedOptionIndex != null || _timedOutCurrent;
    final feedbackStatus = _timedOutCurrent
        ? FeedbackBannerStatus.timedOut
        : (current.isCorrectSelection(_selectedOptionIndex)
            ? FeedbackBannerStatus.correct
            : FeedbackBannerStatus.incorrect);

    final clueText = current.historicalContext.trim().isNotEmpty
        ? current.historicalContext
        : 'Consider the era, materials, and geographic region linked to this topic.';

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  key: const Key('quiz_live_streak_badge'),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: _liveStreak > 0
                        ? feedback.warningContainer
                        : colors.surfaceContainer,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.bolt,
                        size: 15,
                        color: _liveStreak > 0
                            ? feedback.warning
                            : colors.onSurfaceVariant,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        '$_liveStreak',
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: _liveStreak > 0
                              ? feedback.warning
                              : colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                if (widget.mode == QuizMode.timed) ...[
                  const SizedBox(width: 8),
                  Container(
                    key: const Key('quiz_question_timer'),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: _questionRemainingSeconds <= 10
                          ? feedback.dangerContainer
                          : colors.primaryContainer,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      engine.formatDuration(_questionRemainingSeconds),
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: _questionRemainingSeconds <= 10
                            ? feedback.danger
                            : colors.onPrimaryContainer,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Text(
                        'Question ${_index + 1} of ${widget.questions.length}',
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      Chip(
                        label: Text(current.difficulty.label),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      minHeight: 7,
                      value: (_index + 1) / widget.questions.length,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    current.prompt,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    color: colors.surfaceContainerLow,
                    child: Column(
                      children: [
                        InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () => setState(() => _showClue = !_showClue),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.lightbulb_outline,
                                  size: 18,
                                  color: feedback.goldAccent,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    _showClue
                                        ? 'Hide Fact Clue'
                                        : 'Show Fact Clue Hint',
                                    style: theme.textTheme.labelLarge?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Icon(
                                  _showClue
                                      ? Icons.expand_less
                                      : Icons.expand_more,
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (_showClue)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                clueText,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                  height: 1.45,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  for (var i = 0; i < current.options.length; i++) ...[
                    _RunnerOptionTile(
                      label: current.options[i],
                      isSelected: _selectedOptionIndex == i,
                      isCorrectOption: i == current.correctOptionIndex,
                      revealAnswer: answered,
                      onTap: () => _selectOption(i),
                    ),
                    const SizedBox(height: 10),
                  ],
                  if (answered) ...[
                    const SizedBox(height: 8),
                    FeedbackBanner(
                      status: feedbackStatus,
                      correctAnswer: current.correctOptionText,
                      explanation: current.explanation,
                      historicalContext: current.historicalContext,
                    ),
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
            child: Center(
              heightFactor: 1,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 700),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: answered && !_submitting ? _onNextOrResults : null,
                    child: Text(
                      _index < widget.questions.length - 1
                          ? 'Next Question'
                          : 'View Results',
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RunnerOptionTile extends StatelessWidget {
  const _RunnerOptionTile({
    required this.label,
    required this.isSelected,
    required this.isCorrectOption,
    required this.revealAnswer,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final bool isCorrectOption;
  final bool revealAnswer;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final feedback = HeritageFeedbackColors.of(context);

    var borderColor = colors.outlineVariant;
    var fillColor = colors.surfaceContainerLowest;
    if (revealAnswer) {
      if (isCorrectOption) {
        borderColor = feedback.success;
        fillColor = feedback.successContainer;
      } else if (isSelected) {
        borderColor = feedback.danger;
        fillColor = feedback.dangerContainer;
      }
    } else if (isSelected) {
      borderColor = colors.primary;
      fillColor = colors.primaryContainer;
    }

    return Material(
      color: fillColor,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: revealAnswer ? null : onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor, width: 1.3),
          ),
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                ),
          ),
        ),
      ),
    );
  }
}
