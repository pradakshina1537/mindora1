import 'package:flutter/foundation.dart';

/// Tracks consecutive daily study streaks with optional streak shield protection.
@immutable
class LearningStreak {
  const LearningStreak({
    this.currentDays = 0,
    this.longestDays = 0,
    this.lastActiveDate,
    this.streakShields = 1,
    this.shieldsUsedCount = 0,
    this.shieldActiveForDate,
  });

  factory LearningStreak.fromJson(Map<String, dynamic> json) {
    final lastActiveRaw = json['lastActiveDate'] as String?;
    final shieldDateRaw = json['shieldActiveForDate'] as String?;
    return LearningStreak(
      currentDays: (json['currentDays'] as num?)?.toInt() ?? 0,
      longestDays: (json['longestDays'] as num?)?.toInt() ?? 0,
      lastActiveDate:
          lastActiveRaw != null ? DateTime.tryParse(lastActiveRaw) : null,
      streakShields: (json['streakShields'] as num?)?.toInt() ?? 0,
      shieldsUsedCount: (json['shieldsUsedCount'] as num?)?.toInt() ?? 0,
      shieldActiveForDate:
          shieldDateRaw != null ? DateTime.tryParse(shieldDateRaw) : null,
    );
  }

  final int currentDays;
  final int longestDays;
  final DateTime? lastActiveDate;
  final int streakShields;
  final int shieldsUsedCount;
  final DateTime? shieldActiveForDate;

  bool get hasShieldAvailable => streakShields > 0;

  DateTime _dayOnly(DateTime dt) => DateTime.utc(dt.year, dt.month, dt.day);

  /// Updates the streak when the learner completes activity on [activityDate].
  ///
  /// - Same calendar day: preserves current streak.
  /// - Next calendar day: increments streak by 1.
  /// - Single missed day (2-day difference) with an available shield: consumes
  ///   one shield to preserve and increment the streak.
  /// - Larger unshielded gap: resets [currentDays] to 1.
  LearningStreak recordActivity(DateTime activityDate) {
    final today = _dayOnly(activityDate.toUtc());
    if (lastActiveDate == null) {
      return copyWith(
        currentDays: 1,
        longestDays: longestDays < 1 ? 1 : longestDays,
        lastActiveDate: today,
      );
    }

    final previous = _dayOnly(lastActiveDate!.toUtc());
    final dayGap = today.difference(previous).inDays;

    if (dayGap <= 0) {
      return this;
    }

    if (dayGap == 1) {
      final updated = currentDays + 1;
      return copyWith(
        currentDays: updated,
        longestDays: updated > longestDays ? updated : longestDays,
        lastActiveDate: today,
      );
    }

    if (dayGap == 2 && streakShields > 0 && currentDays > 0) {
      final missedDay = previous.add(const Duration(days: 1));
      final updated = currentDays + 1;
      return copyWith(
        currentDays: updated,
        longestDays: updated > longestDays ? updated : longestDays,
        lastActiveDate: today,
        streakShields: streakShields - 1,
        shieldsUsedCount: shieldsUsedCount + 1,
        shieldActiveForDate: missedDay,
      );
    }

    return copyWith(
      currentDays: 1,
      longestDays: longestDays < 1 ? 1 : longestDays,
      lastActiveDate: today,
    );
  }

  /// Grants up to [maxShields] streak shields.
  LearningStreak addShield({int maxShields = 3}) {
    if (streakShields >= maxShields) return this;
    return copyWith(streakShields: streakShields + 1);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'currentDays': currentDays,
      'longestDays': longestDays,
      'lastActiveDate': lastActiveDate?.toUtc().toIso8601String(),
      'streakShields': streakShields,
      'shieldsUsedCount': shieldsUsedCount,
      'shieldActiveForDate': shieldActiveForDate?.toUtc().toIso8601String(),
    };
  }

  LearningStreak copyWith({
    int? currentDays,
    int? longestDays,
    DateTime? lastActiveDate,
    int? streakShields,
    int? shieldsUsedCount,
    DateTime? shieldActiveForDate,
  }) {
    return LearningStreak(
      currentDays: currentDays ?? this.currentDays,
      longestDays: longestDays ?? this.longestDays,
      lastActiveDate: lastActiveDate ?? this.lastActiveDate,
      streakShields: streakShields ?? this.streakShields,
      shieldsUsedCount: shieldsUsedCount ?? this.shieldsUsedCount,
      shieldActiveForDate: shieldActiveForDate ?? this.shieldActiveForDate,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LearningStreak &&
            other.currentDays == currentDays &&
            other.longestDays == longestDays &&
            other.lastActiveDate?.toUtc() == lastActiveDate?.toUtc() &&
            other.streakShields == streakShields &&
            other.shieldsUsedCount == shieldsUsedCount &&
            other.shieldActiveForDate?.toUtc() == shieldActiveForDate?.toUtc());
  }

  @override
  int get hashCode => Object.hash(
        currentDays,
        longestDays,
        lastActiveDate?.toUtc(),
        streakShields,
        shieldsUsedCount,
        shieldActiveForDate?.toUtc(),
      );
}
