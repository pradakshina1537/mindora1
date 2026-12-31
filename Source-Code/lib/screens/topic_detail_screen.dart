import 'package:material_ui/material_ui.dart';

import '../models/heritage_models.dart';
import '../models/quiz_models.dart';
import '../providers/app_state.dart';
import '../theme/mindora_theme.dart';
import '../widgets/fieldbook_badges.dart';
import 'flashcards_screen.dart';
import 'quiz_session_screen.dart';

/// Archival detail screen for a [HeritageTopic] featuring [FactExampleTile] cards,
/// top bookmark toggle, collapsible personal study notes, and a pinned action bar.
class TopicDetailScreen extends StatefulWidget {
  const TopicDetailScreen({
    super.key,
    required this.appState,
    required this.topic,
  });

  final AppState appState;
  final HeritageTopic topic;

  @override
  State<TopicDetailScreen> createState() => _TopicDetailScreenState();
}

class _TopicDetailScreenState extends State<TopicDetailScreen> {
  late final TextEditingController _noteController;
  bool _noteSavedBanner = false;

  @override
  void initState() {
    super.initState();
    _noteController = TextEditingController(
      text: widget.appState.noteForTopic(widget.topic.id),
    );
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _saveNote() async {
    await widget.appState.saveTopicNote(widget.topic.id, _noteController.text);
    if (!mounted) return;
    setState(() => _noteSavedBanner = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Personal study note saved.')),
    );
  }

  void _openFlashcards() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => FlashcardsScreen(
          appState: widget.appState,
          topics: [widget.topic],
          deckTitle: '${widget.topic.title} Deck',
        ),
      ),
    );
  }

  void _openTopicQuiz() {
    var questions = widget.appState.quizEngine.filterQuestions(
      topicId: widget.topic.id,
      shuffle: true,
    );
    if (questions.isEmpty) {
      questions = widget.appState.quizEngine.filterQuestions(
        categoryId: widget.topic.categoryId,
        shuffle: true,
        limit: 5,
      );
    }

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => QuizSessionScreen(
          appState: widget.appState,
          questions: questions,
          mode: QuizMode.practice,
          difficulty: QuizDifficulty.medium,
          categoryId: widget.topic.categoryId,
          topicId: widget.topic.id,
          title: '${widget.topic.title} Quiz',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final topic = widget.topic;
    return ListenableBuilder(
      listenable: widget.appState,
      builder: (context, _) {
        final theme = Theme.of(context);
        final colors = theme.colorScheme;
        final feedback = HeritageFeedbackColors.of(context);
        final isBookmarked = widget.appState.isBookmarked(topic.id);
        final isStudied = widget.appState.isStudied(topic.id);

        return Scaffold(
          appBar: AppBar(
            title: Text(topic.title),
            actions: [
              IconButton(
                tooltip: isBookmarked ? 'Remove bookmark' : 'Bookmark topic',
                onPressed: () => widget.appState.toggleBookmark(topic.id),
                icon: Icon(
                  isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                  color: isBookmarked ? colors.primary : null,
                ),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 760),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                          if (isStudied) const StudiedCheckBadge(),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        topic.summary,
                        style: theme.textTheme.bodyLarge?.copyWith(height: 1.45),
                      ),
                      if (topic.tags.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            for (final tag in topic.tags)
                              Chip(
                                label: Text('#$tag'),
                                visualDensity: VisualDensity.compact,
                              ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 18),
                      Text(
                        'Archival Facts & Examples',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 10),
                      for (final fact in topic.facts) ...[
                        FactExampleTile(fact: fact),
                        const SizedBox(height: 10),
                      ],
                      const SizedBox(height: 6),
                      Card(
                        child: ExpansionTile(
                          initiallyExpanded:
                              _noteController.text.trim().isNotEmpty,
                          leading: const Icon(Icons.edit_note_outlined),
                          title: const Text('Personal Study Notes'),
                          subtitle: Text(
                            _noteController.text.trim().isEmpty
                                ? 'Tap to record reflections for this topic'
                                : 'Saved note attached',
                          ),
                          childrenPadding:
                              const EdgeInsets.fromLTRB(16, 0, 16, 16),
                          children: [
                            TextField(
                              controller: _noteController,
                              maxLines: 4,
                              onChanged: (_) {
                                if (_noteSavedBanner) {
                                  setState(() => _noteSavedBanner = false);
                                }
                              },
                              decoration: const InputDecoration(
                                hintText:
                                    'Write key dates, comparisons, or memory cues...',
                              ),
                            ),
                            const SizedBox(height: 10),
                            Align(
                              alignment: Alignment.centerRight,
                              child: FilledButton.tonalIcon(
                                onPressed: _saveNote,
                                icon: const Icon(Icons.save_outlined),
                                label: Text(
                                  _noteSavedBanner ? 'Saved' : 'Save Note',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          bottomNavigationBar: SafeArea(
            child: Material(
              elevation: 0,
              color: colors.surfaceContainerLowest,
              shape: Border(
                top: BorderSide(color: colors.outlineVariant),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () =>
                            widget.appState.markTopicStudied(topic.id),
                        style: isStudied
                            ? OutlinedButton.styleFrom(
                                foregroundColor: feedback.success,
                                side: BorderSide(color: feedback.success),
                              )
                            : null,
                        icon: Icon(
                          isStudied
                              ? Icons.check_circle
                              : Icons.check_circle_outline,
                          size: 18,
                        ),
                        label: Text(isStudied ? 'Studied' : 'Mark Studied'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton.tonalIcon(
                        onPressed: _openFlashcards,
                        icon: const Icon(Icons.style_outlined, size: 18),
                        label: const Text('Flashcards'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _openTopicQuiz,
                        icon: const Icon(Icons.quiz_outlined, size: 18),
                        label: const Text('Topic Quiz'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Tile card presenting a [LearningFact]'s fact text, real-world example,
/// and historical context in an archival fieldbook layout.
class FactExampleTile extends StatelessWidget {
  const FactExampleTile({super.key, required this.fact});

  final LearningFact fact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final feedback = HeritageFeedbackColors.of(context);

    return Card(
      color: colors.surfaceContainerLowest,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.auto_awesome, size: 16, color: feedback.goldAccent),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    fact.title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              fact.factText,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Example',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    fact.example,
                    style: theme.textTheme.bodySmall?.copyWith(height: 1.4),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Historical Context',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colors.secondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    fact.historicalContext,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
