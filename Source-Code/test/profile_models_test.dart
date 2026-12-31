import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import 'package:mindora/models/profile_models.dart';

void main() {
  group('Profile, Avatar, Badge, Streak & Scoreboard models', () {
    test('HeritageAvatars provides 10 unique avatars and safe fallback', () {
      expect(HeritageAvatars.all.length, 10);
      final ids = HeritageAvatars.all.map((a) => a.id).toSet();
      expect(ids.length, 10);
      expect(HeritageAvatars.byId('astronomer').name, 'Star Navigator');
      expect(HeritageAvatars.byId('unknown-id'), HeritageAvatars.all.first);
    });

    test('LearningStreak supports consecutive days and streak shield recovery', () {
      final day1 = DateTime.utc(2026, 12, 1);
      final day2 = DateTime.utc(2026, 12, 2);
      final day4 = DateTime.utc(2026, 12, 4); // 1 missed day (Dec 3)
      final day8 = DateTime.utc(2026, 12, 8); // unshielded multi-day gap

      var streak = const LearningStreak(streakShields: 1)
          .recordActivity(day1)
          .recordActivity(day2);
      expect(streak.currentDays, 2);
      expect(streak.longestDays, 2);
      expect(streak.streakShields, 1);

      // Shield protects the 1-day gap between Dec 2 and Dec 4
      streak = streak.recordActivity(day4);
      expect(streak.currentDays, 3);
      expect(streak.streakShields, 0);
      expect(streak.shieldsUsedCount, 1);
      expect(streak.shieldActiveForDate, DateTime.utc(2026, 12, 3));

      // Unshielded larger gap resets current streak while keeping longestDays
      streak = streak.recordActivity(day8);
      expect(streak.currentDays, 1);
      expect(streak.longestDays, 3);

      final decoded = LearningStreak.fromJson(
        jsonDecode(jsonEncode(streak.toJson())) as Map<String, dynamic>,
      );
      expect(decoded, streak);
    });

    test('LearnerProfile supports 4-digit PIN protection and guest mode', () {
      final now = DateTime.utc(2026, 12, 31, 11, 0);
      final guest = LearnerProfile.guest(now: now);
      expect(guest.isGuest, isTrue);
      expect(guest.hasPinProtection, isFalse);
      expect(guest.verifyPin('0000'), isTrue);

      final scholar = LearnerProfile.create(
        id: 'learner-1',
        displayName: 'Aria',
        avatarId: 'architect',
        pin: '2026',
        now: now,
      );
      expect(scholar.isGuest, isFalse);
      expect(scholar.hasPinProtection, isTrue);
      expect(scholar.verifyPin('2026'), isTrue);
      expect(scholar.verifyPin('9999'), isFalse);
      expect(scholar.avatar.name, 'Arch Builder');

      expect(
        () => LearnerProfile.create(
          id: 'bad',
          displayName: 'Bad',
          pin: '12a4',
        ),
        throwsArgumentError,
      );

      final decoded = LearnerProfile.fromJson(
        jsonDecode(jsonEncode(scholar.toJson())) as Map<String, dynamic>,
      );
      expect(decoded, scholar);
      expect(decoded.verifyPin('2026'), isTrue);
    });

    test('HeritageBadge and ScoreboardEntry serialize cleanly via JSON', () {
      final unlockedAt = DateTime.utc(2026, 12, 31, 9, 30);
      final badge = HeritageBadge(
        id: 'badge-first-arch',
        title: 'Keystone Scholar',
        description: 'Completed the Classical Architecture module.',
        tier: BadgeTier.gold,
        unlockedAt: unlockedAt,
      );
      expect(badge.isUnlocked, isTrue);
      final decodedBadge = HeritageBadge.fromJson(
        jsonDecode(jsonEncode(badge.toJson())) as Map<String, dynamic>,
      );
      expect(decodedBadge, badge);

      final entry = ScoreboardEntry(
        id: 'sb-1',
        learnerId: 'learner-1',
        displayName: 'Aria',
        avatarId: 'astronomer',
        isGuest: false,
        score: 420,
        accuracyPercent: 92.5,
        quizzesCompleted: 6,
        streakDays: 4,
        recordedAt: unlockedAt,
      );
      final decodedEntry = ScoreboardEntry.fromJson(
        jsonDecode(jsonEncode(entry.toJson())) as Map<String, dynamic>,
      );
      expect(decodedEntry, entry);
      expect(decodedEntry.avatar.name, 'Star Navigator');
    });
  });
}
