import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/quiz_models.dart';
import '../providers/app_state.dart';
import '../services/quiz_engine.dart';
import '../theme/mindora_theme.dart';
import '../widgets/feedback_banner.dart';

/// Interactive quiz runner using [FeedbackBanner] and [AppState.submitQuizAttempt].
class QuizSessionScreen extends StatefulWidget {
  const QuizSessionScreen({
    super.key,
    required this.appState,
    required this.questions,
    required this.mode,
    required this.difficulty,
    this.categoryId = '',
    this.topicId = '',
    this.title = 'Heritage Quiz',
    this.timeLimitSeconds,
  });

  final AppState appState;
  final List<QuizQuestion> questions;
  final QuizMode mode;
  final QuizDifficulty difficulty;
  final String categoryId;
  final String topicId;
  final String title;
  final int? timeLimitSeconds;

  @override
  State<QuizSessionScreen> createState() => _QuizSessionScreenState();
}

class _QuizSessionScreenState extends State<QuizSessionScreen> {
  int _index = 0;
  int? _selectedOptionIndex;
  bool _timedOutCurrent = false;
  int _elapsedSeconds = 0;
  late int _remainingSeconds;
  Timer? _timer;
  final Map<String, int> _answersByQuestionId = <String, int>{};
  QuizSessionResult? _result;

  @override
  void initState() {
    super.initState();
    _remainingSeconds = widget.timeLimitSeconds ?? widget.appState.timerSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _result != null) return;
      setState(() {
        _elapsedSeconds++;
        if (widget.mode == QuizMode.timed &&
            _selectedOptionIndex == null &&
            !_timedOutCurrent) {
          if (_remainingSeconds > 0) {
            _remainingSeconds--;
          }
          if (_remainingSeconds == 0) {
            _timedOutCurrent = true;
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
    setState(() {
      _selectedOptionIndex = optionIndex;
      _answersByQuestionId[current.id] = optionIndex;
    });
  }

  Future<void> _advance() async {
    if (_index < widget.questions.length - 1) {
      setState(() {
        _index++;
        _selectedOptionIndex = null;
        _timedOutCurrent = false;
      });
      return;
    }

    _timer?.cancel();
    final saved = await widget.appState.submitQuizAttempt(
      categoryId: widget.categoryId,
      topicId: widget.topicId,
      mode: widget.mode,
      difficulty: widget.difficulty,
      questions: widget.questions,
      answersByQuestionId: _answersByQuestionId,
      durationSeconds: _elapsedSeconds,
      timeLimitSeconds:
          widget.mode == QuizMode.timed ? widget.timeLimitSeconds : null,
    );

    if (!mounted) return;
    setState(() {
      _result = saved;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final engine = widget.appState.quizEngine;

    if (widget.questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text('No matching questions found for this selection.'),
          ),
        ),
      );
    }

    if (_result != null) {
      final result = _result!;
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz Complete')),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.emoji_events_outlined,
                        size: 44,
                        color: colors.primary,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '${result.attempt.correctAnswers} / ${result.attempt.totalQuestions} Correct',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Accuracy: ${result.attempt.accuracyPercent}% • Score: ${result.attempt.scorePoints} pts • +${result.xpEarned} XP',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Best Answer Streak: ${result.maxAnswerStreak} • Time: ${engine.formatDuration(result.attempt.durationSeconds)}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('Return'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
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

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                widget.mode == QuizMode.timed
                    ? engine.formatDuration(_remainingSeconds)
                    : engine.formatDuration(_elapsedSeconds),
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: widget.mode == QuizMode.timed && _remainingSeconds <= 15
                      ? HeritageFeedbackColors.of(context).danger
                      : colors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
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
                      Chip(label: Text(current.difficulty.label)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: (_index + 1) / widget.questions.length,
                  ),
                  const SizedBox(height: 18),
                  Text(
                    current.prompt,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 16),
                  for (var i = 0; i < current.options.length; i++) ...[
                    _QuizOptionTile(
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
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: _advance,
                      child: Text(
                        _index < widget.questions.length - 1
                            ? 'Next Question'
                            : 'Finish Quiz',
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuizOptionTile extends StatelessWidget {
  const _QuizOptionTile({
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

    Color borderColor = colors.outlineVariant;
    Color fillColor = colors.surfaceContainerLowest;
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
