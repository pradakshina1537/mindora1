import 'package:flutter/foundation.dart';

/// Recognition tiers for unlocked [HeritageBadge] achievements.
enum BadgeTier {
  bronze,
  silver,
  gold,
  laurel;

  static BadgeTier fromName(String? value) {
    return BadgeTier.values.firstWhere(
      (e) => e.name == value,
      orElse: () => BadgeTier.bronze,
    );
  }
}

/// Achievement badge earned through heritage study and quiz milestones.
@immutable
class HeritageBadge {
  const HeritageBadge({
    required this.id,
    required this.title,
    required this.description,
    this.iconName = 'military_tech',
    this.tier = BadgeTier.bronze,
    this.unlockedAt,
  });

  factory HeritageBadge.fromJson(Map<String, dynamic> json) {
    final rawDate = json['unlockedAt'] as String?;
    return HeritageBadge(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      iconName: json['iconName'] as String? ?? 'military_tech',
      tier: BadgeTier.fromName(json['tier'] as String?),
      unlockedAt: rawDate != null ? DateTime.tryParse(rawDate) : null,
    );
  }

  final String id;
  final String title;
  final String description;
  final String iconName;
  final BadgeTier tier;
  final DateTime? unlockedAt;

  bool get isUnlocked => unlockedAt != null;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'description': description,
      'iconName': iconName,
      'tier': tier.name,
      'unlockedAt': unlockedAt?.toUtc().toIso8601String(),
    };
  }

  HeritageBadge copyWith({
    String? id,
    String? title,
    String? description,
    String? iconName,
    BadgeTier? tier,
    DateTime? unlockedAt,
    bool clearUnlockedAt = false,
  }) {
    return HeritageBadge(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      iconName: iconName ?? this.iconName,
      tier: tier ?? this.tier,
      unlockedAt: clearUnlockedAt ? null : (unlockedAt ?? this.unlockedAt),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HeritageBadge &&
            other.id == id &&
            other.title == title &&
            other.description == description &&
            other.iconName == iconName &&
            other.tier == tier &&
            other.unlockedAt?.toUtc() == unlockedAt?.toUtc());
  }

  @override
  int get hashCode => Object.hash(
        id,
        title,
        description,
        iconName,
        tier,
        unlockedAt?.toUtc(),
      );
}
