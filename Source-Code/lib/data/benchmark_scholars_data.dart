import '../models/profile_models.dart';
import '../models/quiz_models.dart';

/// Supported sorting criteria for the offline heritage scholar leaderboard.
enum LeaderboardSort {
  xp,
  accuracy,
  quizzes;

  String get label => switch (this) {
        LeaderboardSort.xp => 'XP',
        LeaderboardSort.accuracy => 'Accuracy',
        LeaderboardSort.quizzes => 'Quizzes',
      };
}

/// Improvement comparison between the two most recent quiz attempts.
class AttemptImprovementDelta {
  const AttemptImprovementDelta({
    required this.latestAttempt,
    required this.previousAttempt,
    required this.accuracyDeltaPercent,
    required this.scoreDelta,
  });

  final QuizAttempt latestAttempt;
  final QuizAttempt previousAttempt;
  final double accuracyDeltaPercent;
  final int scoreDelta;

  bool get isImproved => accuracyDeltaPercent > 0 || scoreDelta > 0;
}

/// Curated offline benchmark scholar entries for local leaderboard comparison.
abstract final class BenchmarkScholarsData {
  static final List<ScoreboardEntry> entries = List<ScoreboardEntry>.unmodifiable(
    <ScoreboardEntry>[
      ScoreboardEntry(
        id: 'bench-hypatia',
        learnerId: 'scholar-hypatia',
        displayName: 'Hypatia of Alexandria',
        avatarId: 'astronomer',
        isGuest: false,
        score: 940,
        accuracyPercent: 95.0,
        quizzesCompleted: 18,
        streakDays: 14,
        recordedAt: DateTime.utc(2026, 12, 15),
      ),
      ScoreboardEntry(
        id: 'bench-albiruni',
        learnerId: 'scholar-albiruni',
        displayName: 'Al-Biruni of Khwarazm',
        avatarId: 'alchemist',
        isGuest: false,
        score: 820,
        accuracyPercent: 91.5,
        quizzesCompleted: 15,
        streakDays: 11,
        recordedAt: DateTime.utc(2026, 12, 18),
      ),
      ScoreboardEntry(
        id: 'bench-murasaki',
        learnerId: 'scholar-murasaki',
        displayName: 'Lady Murasaki',
        avatarId: 'scribe',
        isGuest: false,
        score: 680,
        accuracyPercent: 89.0,
        quizzesCompleted: 12,
        streakDays: 9,
        recordedAt: DateTime.utc(2026, 12, 20),
      ),
      ScoreboardEntry(
        id: 'bench-battuta',
        learnerId: 'scholar-battuta',
        displayName: 'Ibn Battuta',
        avatarId: 'cartographer',
        isGuest: false,
        score: 540,
        accuracyPercent: 82.0,
        quizzesCompleted: 14,
        streakDays: 7,
        recordedAt: DateTime.utc(2026, 12, 22),
      ),
      ScoreboardEntry(
        id: 'bench-vitruvius',
        learnerId: 'scholar-vitruvius',
        displayName: 'Marcus Vitruvius',
        avatarId: 'architect',
        isGuest: false,
        score: 410,
        accuracyPercent: 86.0,
        quizzesCompleted: 8,
        streakDays: 5,
        recordedAt: DateTime.utc(2026, 12, 24),
      ),
    ],
  );
}
