import '../models/profile_models.dart';
import '../models/quiz_models.dart';

/// Evaluates and surfaces Mindora's heritage achievement badges.
abstract final class HeritageBadgesData {
  static List<HeritageBadge> evaluate({
    required int totalXp,
    required int studiedCount,
    required List<QuizAttempt> attempts,
    required LearningStreak streak,
    DateTime? unlockedTimestamp,
  }) {
    final ts = unlockedTimestamp ?? DateTime.utc(2026, 12, 31);
    final hasPerfect = attempts.any((a) => a.isPerfect);
    final hasTimed = attempts.any((a) => a.mode == QuizMode.timed);
    final hasReview = attempts.any((a) => a.mode == QuizMode.mistakeReview);

    return <HeritageBadge>[
      HeritageBadge(
        id: 'badge-first-scroll',
        title: 'First Scroll',
        description: 'Study your first heritage topic.',
        iconName: 'menu_book',
        tier: BadgeTier.bronze,
        unlockedAt: studiedCount >= 1 ? ts : null,
      ),
      HeritageBadge(
        id: 'badge-field-archivist',
        title: 'Field Archivist',
        description: 'Study 5 curated heritage topics.',
        iconName: 'collections_bookmark',
        tier: BadgeTier.silver,
        unlockedAt: studiedCount >= 5 ? ts : null,
      ),
      HeritageBadge(
        id: 'badge-first-trial',
        title: 'Trial Initiated',
        description: 'Complete your first heritage quiz.',
        iconName: 'quiz',
        tier: BadgeTier.bronze,
        unlockedAt: attempts.isNotEmpty ? ts : null,
      ),
      HeritageBadge(
        id: 'badge-flawless-scribe',
        title: 'Flawless Scribe',
        description: 'Achieve 100% accuracy on any quiz.',
        iconName: 'workspace_premium',
        tier: BadgeTier.gold,
        unlockedAt: hasPerfect ? ts : null,
      ),
      HeritageBadge(
        id: 'badge-chronometer',
        title: 'Solar Chronometer',
        description: 'Complete a Timed mode quiz.',
        iconName: 'timer',
        tier: BadgeTier.silver,
        unlockedAt: hasTimed ? ts : null,
      ),
      HeritageBadge(
        id: 'badge-restorer',
        title: 'Kintsugi Restorer',
        description: 'Complete a Mistake Review session.',
        iconName: 'auto_fix_high',
        tier: BadgeTier.silver,
        unlockedAt: hasReview ? ts : null,
      ),
      HeritageBadge(
        id: 'badge-steady-flame',
        title: 'Steady Flame',
        description: 'Reach a 3-day learning streak.',
        iconName: 'local_fire_department',
        tier: BadgeTier.gold,
        unlockedAt: streak.longestDays >= 3 ? ts : null,
      ),
      HeritageBadge(
        id: 'badge-laurel-polymath',
        title: 'Laurel Polymath',
        description: 'Earn 500+ total XP across Mindora.',
        iconName: 'military_tech',
        tier: BadgeTier.laurel,
        unlockedAt: totalXp >= 500 ? ts : null,
      ),
    ];
  }
}
