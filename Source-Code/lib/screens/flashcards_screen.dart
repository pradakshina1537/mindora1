import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../models/heritage_models.dart';
import '../providers/app_state.dart';
import '../theme/mindora_theme.dart';
import '../widgets/fieldbook_badges.dart';

/// Interactive spaced-repetition flashcards deck with animated flip cards,
/// Got It / Review Again controls, mastery progress bar, and +15 bonus XP.
class FlashcardsScreen extends StatefulWidget {
  const FlashcardsScreen({
    super.key,
    required this.appState,
    required this.topics,
    this.deckTitle = 'Archival Flashcards',
  });

  final AppState appState;
  final List<HeritageTopic> topics;
  final String deckTitle;

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  late List<LearningFact> _allCards;
  late List<LearningFact> _queue;
  final Set<String> _masteredIds = <String>{};
  bool _isFlipped = false;
  bool _bonusAwarded = false;
  int _reviewAgainCount = 0;

  @override
  void initState() {
    super.initState();
    _initDeck();
  }

  void _initDeck() {
    final cards = <LearningFact>[];
    for (final topic in widget.topics) {
      if (topic.facts.isNotEmpty) {
        cards.addAll(topic.facts);
      } else {
        cards.add(
          LearningFact(
            id: 'fallback-${topic.id}',
            topicId: topic.id,
            title: topic.title,
            region: topic.region,
            era: topic.era,
            summary: topic.summary,
            tags: topic.tags,
            factText: topic.factText.isNotEmpty ? topic.factText : topic.summary,
            example: topic.example,
            historicalContext: topic.historicalContext,
          ),
        );
      }
    }
    _allCards = cards;
    _queue = List<LearningFact>.from(cards);
    _masteredIds.clear();
    _isFlipped = false;
    _reviewAgainCount = 0;
  }

  Future<void> _onGotIt() async {
    if (_queue.isEmpty) return;
    final current = _queue.removeAt(0);
    setState(() {
      _masteredIds.add(current.id);
      _isFlipped = false;
    });

    if (_queue.isEmpty && !_bonusAwarded) {
      _bonusAwarded = true;
      await widget.appState.awardFlashcardsBonusXp(
        bonusXp: 15,
        studiedTopicIds: widget.topics.map((t) => t.id),
      );
    }
  }

  void _onReviewAgain() {
    if (_queue.isEmpty) return;
    final current = _queue.removeAt(0);
    setState(() {
      // Spaced repetition re-insertion: place 2 cards later or at queue tail.
      final insertIndex = math.min(2, _queue.length);
      _queue.insert(insertIndex, current);
      _reviewAgainCount++;
      _isFlipped = false;
    });
  }

  void _restartDeck() {
    setState(() {
      _queue = List<LearningFact>.from(_allCards);
      _masteredIds.clear();
      _isFlipped = false;
      _reviewAgainCount = 0;
      _bonusAwarded = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final feedback = HeritageFeedbackColors.of(context);

    final total = _allCards.length;
    final mastered = _masteredIds.length;
    final progress = total == 0 ? 1.0 : mastered / total;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.deckTitle),
      ),
      body: SafeArea(
        child: total == 0
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    'No flashcards available for this selection.',
                    style: theme.textTheme.bodyLarge,
                  ),
                ),
              )
            : Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 620),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Mastery: $mastered / $total cards',
                              style: theme.textTheme.labelLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              '${(progress * 100).round()}%',
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: colors.primary,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            minHeight: 8,
                            value: progress,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Expanded(
                          child: _queue.isEmpty
                              ? _FlashcardsCompletedCard(
                                  totalCards: total,
                                  reviewAgainCount: _reviewAgainCount,
                                  onStudyAgain: _restartDeck,
                                  onDone: () => Navigator.of(context).pop(),
                                )
                              : _AnimatedFlipStudyCard(
                                  fact: _queue.first,
                                  isFlipped: _isFlipped,
                                  onToggleFlip: () =>
                                      setState(() => _isFlipped = !_isFlipped),
                                  goldAccent: feedback.goldAccent,
                                ),
                        ),
                        if (_queue.isNotEmpty) ...[
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: _onReviewAgain,
                                  icon: const Icon(Icons.refresh),
                                  label: const Text('Review Again'),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: FilledButton.icon(
                                  onPressed: _onGotIt,
                                  style: FilledButton.styleFrom(
                                    backgroundColor: feedback.success,
                                    foregroundColor: feedback.onSuccess,
                                  ),
                                  icon: const Icon(Icons.check_circle_outline),
                                  label: const Text('Got It'),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}

class _AnimatedFlipStudyCard extends StatelessWidget {
  const _AnimatedFlipStudyCard({
    required this.fact,
    required this.isFlipped,
    required this.onToggleFlip,
    required this.goldAccent,
  });

  final LearningFact fact;
  final bool isFlipped;
  final VoidCallback onToggleFlip;
  final Color goldAccent;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onToggleFlip,
      child: TweenAnimationBuilder<double>(
        duration: const Duration(milliseconds: 360),
        curve: Curves.easeInOutCubic,
        tween: Tween<double>(begin: 0, end: isFlipped ? 1 : 0),
        builder: (context, value, _) {
          final angle = value * math.pi;
          final showBack = value >= 0.5;
          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(angle),
            child: showBack
                ? Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()..rotateY(math.pi),
                    child: _CardFaceBack(fact: fact, goldAccent: goldAccent),
                  )
                : _CardFaceFront(fact: fact, goldAccent: goldAccent),
          );
        },
      ),
    );
  }
}

class _CardFaceFront extends StatelessWidget {
  const _CardFaceFront({required this.fact, required this.goldAccent});

  final LearningFact fact;
  final Color goldAccent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Card(
      color: colors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: goldAccent.withValues(alpha: 0.5), width: 1.4),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                ArchivalMetaBadge(
                  icon: Icons.public_outlined,
                  label: fact.region,
                ),
                ArchivalMetaBadge(
                  icon: Icons.schedule_outlined,
                  label: fact.era,
                ),
              ],
            ),
            const Spacer(),
            Text(
              fact.title,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              fact.summary,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: colors.onSurfaceVariant,
                height: 1.45,
              ),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.touch_app_outlined, size: 18, color: colors.primary),
                const SizedBox(width: 6),
                Text(
                  'Tap card to reveal historical fact',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CardFaceBack extends StatelessWidget {
  const _CardFaceBack({required this.fact, required this.goldAccent});

  final LearningFact fact;
  final Color goldAccent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Card(
      color: colors.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: colors.primary.withValues(alpha: 0.55), width: 1.4),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.auto_awesome, size: 16, color: goldAccent),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    fact.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: colors.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              fact.factText,
              style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
            ),
            const SizedBox(height: 14),
            Text(
              'Real-World Example',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              fact.example,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'Historical Context',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              fact.historicalContext,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
                height: 1.45,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FlashcardsCompletedCard extends StatelessWidget {
  const _FlashcardsCompletedCard({
    required this.totalCards,
    required this.reviewAgainCount,
    required this.onStudyAgain,
    required this.onDone,
  });

  final int totalCards;
  final int reviewAgainCount;
  final VoidCallback onStudyAgain;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final feedback = HeritageFeedbackColors.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 32,
              backgroundColor: feedback.successContainer,
              child: Icon(
                Icons.workspace_premium_outlined,
                size: 34,
                color: feedback.success,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Deck Mastered!',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Completed $totalCards flashcards ($reviewAgainCount repeated for recall).',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.tertiaryContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '+15 Bonus XP Awarded',
                style: theme.textTheme.titleSmall?.copyWith(
                  color: Theme.of(context).colorScheme.onTertiaryContainer,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onStudyAgain,
                    child: const Text('Study Again'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: onDone,
                    child: const Text('Done'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
