import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../data/heritage_topic_data.dart';
import '../models/quiz_models.dart';
import '../providers/app_state.dart';
import 'quiz_runner_screen.dart';

/// Quiz configuration screen supporting category/mixed selection,
/// practice/timed/mistake-review modes, difficulty tiers, resizable question
/// count (10/20/30 or slider), and a pinned Start Quiz button.
class QuizSetupScreen extends StatefulWidget {
  const QuizSetupScreen({super.key, required this.appState});

  final AppState appState;

  @override
  State<QuizSetupScreen> createState() => _QuizSetupScreenState();
}

class _QuizSetupScreenState extends State<QuizSetupScreen> {
  String _selectedCategoryId = 'all';
  QuizMode _selectedMode = QuizMode.practice;
  QuizDifficulty? _selectedDifficulty;
  int _questionCount = 10;

  List<QuizQuestion> get _matchingQuestions {
    return widget.appState.quizEngine.filterQuestions(
      categoryId: _selectedCategoryId,
      difficulty: _selectedDifficulty,
      mode: _selectedMode,
      mistakeBankIds: widget.appState.unresolvedMistakeIds,
    );
  }

  void _startQuiz() {
    final pool = widget.appState.quizEngine.filterQuestions(
      categoryId: _selectedCategoryId,
      difficulty: _selectedDifficulty,
      mode: _selectedMode,
      mistakeBankIds: widget.appState.unresolvedMistakeIds,
      shuffle: true,
      limit: _questionCount,
    );

    if (pool.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No matching questions available for this filter.'),
        ),
      );
      return;
    }

    final categoryTitle = _selectedCategoryId == 'all'
        ? 'Mixed Heritage'
        : (HeritageTopicData.categoryById(_selectedCategoryId)?.title ??
            'Heritage');

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => QuizRunnerScreen(
          appState: widget.appState,
          questions: pool,
          mode: _selectedMode,
          difficulty: _selectedDifficulty ?? QuizDifficulty.medium,
          categoryId: _selectedCategoryId == 'all' ? '' : _selectedCategoryId,
          title: '$categoryTitle • ${_selectedMode.label}',
          perQuestionSeconds: _selectedMode == QuizMode.timed
              ? widget.appState.timerSeconds
              : null,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final availableCount = _matchingQuestions.length;
    final maxSlider = math.max(10, math.min(30, availableCount == 0 ? 30 : availableCount));
    final effectiveCount = _questionCount.clamp(5, maxSlider);
    final unresolvedMistakes = widget.appState.unresolvedMistakeIds.length;

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 820),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quiz Studio',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Configure your offline heritage session ($availableCount matching questions).',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Category or Mixed',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          ChoiceChip(
                            label: const Text('Mixed (All)'),
                            selected: _selectedCategoryId == 'all',
                            onSelected: (_) =>
                                setState(() => _selectedCategoryId = 'all'),
                          ),
                          for (final cat in HeritageTopicData.categories)
                            ChoiceChip(
                              label: Text(cat.title),
                              selected: _selectedCategoryId == cat.id,
                              onSelected: (_) =>
                                  setState(() => _selectedCategoryId = cat.id),
                            ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Quiz Mode',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          ChoiceChip(
                            label: const Text('Practice'),
                            selected: _selectedMode == QuizMode.practice,
                            onSelected: (_) =>
                                setState(() => _selectedMode = QuizMode.practice),
                          ),
                          ChoiceChip(
                            label: Text(
                              'Timed (${widget.appState.timerSeconds}s)',
                            ),
                            selected: _selectedMode == QuizMode.timed,
                            onSelected: (_) =>
                                setState(() => _selectedMode = QuizMode.timed),
                          ),
                          ChoiceChip(
                            label: Text(
                              'Mistake Review ($unresolvedMistakes)',
                            ),
                            selected: _selectedMode == QuizMode.mistakeReview,
                            onSelected: (_) => setState(
                              () => _selectedMode = QuizMode.mistakeReview,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Difficulty Tier',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          ChoiceChip(
                            label: const Text('All Tiers'),
                            selected: _selectedDifficulty == null,
                            onSelected: (_) =>
                                setState(() => _selectedDifficulty = null),
                          ),
                          for (final diff in QuizDifficulty.values)
                            ChoiceChip(
                              label: Text(diff.label),
                              selected: _selectedDifficulty == diff,
                              onSelected: (_) =>
                                  setState(() => _selectedDifficulty = diff),
                            ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          Text(
                            'Question Count: $effectiveCount',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const Spacer(),
                          for (final preset in const [10, 20, 30]) ...[
                            Padding(
                              padding: const EdgeInsets.only(left: 6),
                              child: ChoiceChip(
                                label: Text('$preset'),
                                selected: _questionCount == preset,
                                onSelected: (_) =>
                                    setState(() => _questionCount = preset),
                              ),
                            ),
                          ],
                        ],
                      ),
                      Slider(
                        min: 5,
                        max: maxSlider.toDouble(),
                        divisions: math.max(1, maxSlider - 5),
                        value: effectiveCount.toDouble(),
                        label: '$effectiveCount',
                        onChanged: (v) =>
                            setState(() => _questionCount = v.round()),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Material(
          color: colors.surfaceContainerLowest,
          shape: Border(top: BorderSide(color: colors.outlineVariant)),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: availableCount > 0 ? _startQuiz : null,
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: Text(
                      availableCount > 0
                          ? 'Start Quiz ($effectiveCount Questions)'
                          : 'No Questions Available',
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
