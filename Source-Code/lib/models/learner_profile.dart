import 'package:flutter/foundation.dart';

import 'heritage_avatar.dart';
import 'learning_streak.dart';

/// Represents a Mindora learner profile with optional 4-digit PIN protection,
/// heritage avatar selection, streak shields, and guest mode support.
@immutable
class LearnerProfile {
  const LearnerProfile({
    required this.id,
    required this.displayName,
    this.avatarId = 'scribe',
    this.isGuest = false,
    this.pinHash,
    this.totalXp = 0,
    this.streak = const LearningStreak(),
    this.earnedBadgeIds = const <String>[],
    this.mistakenQuestionIds = const <String>[],
    required this.createdAt,
    required this.lastSeenAt,
  });

  /// Creates a guest learner profile with no PIN lock.
  factory LearnerProfile.guest({
    String id = 'guest-explorer',
    String displayName = 'Guest Explorer',
    String avatarId = 'cartographer',
    DateTime? now,
  }) {
    final ts = (now ?? DateTime.now()).toUtc();
    return LearnerProfile(
      id: id,
      displayName: displayName,
      avatarId: HeritageAvatars.byId(avatarId).id,
      isGuest: true,
      streak: const LearningStreak(streakShields: 1),
      createdAt: ts,
      lastSeenAt: ts,
    );
  }

  /// Creates a named learner profile with optional validated 4-digit PIN.
  factory LearnerProfile.create({
    required String id,
    required String displayName,
    String avatarId = 'scribe',
    String? pin,
    DateTime? now,
  }) {
    if (pin != null && pin.isNotEmpty && !isValidPin(pin)) {
      throw ArgumentError.value(pin, 'pin', 'PIN must be exactly 4 digits.');
    }
    final ts = (now ?? DateTime.now()).toUtc();
    return LearnerProfile(
      id: id,
      displayName: displayName,
      avatarId: HeritageAvatars.byId(avatarId).id,
      isGuest: false,
      pinHash: (pin == null || pin.isEmpty) ? null : hashPin(pin),
      streak: const LearningStreak(streakShields: 1),
      createdAt: ts,
      lastSeenAt: ts,
    );
  }

  factory LearnerProfile.fromJson(Map<String, dynamic> json) {
    final createdRaw = json['createdAt'] as String?;
    final lastSeenRaw = json['lastSeenAt'] as String?;
    final epoch = DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
    return LearnerProfile(
      id: json['id'] as String? ?? '',
      displayName: json['displayName'] as String? ?? 'Learner',
      avatarId: json['avatarId'] as String? ?? 'scribe',
      isGuest: json['isGuest'] as bool? ?? false,
      pinHash: json['pinHash'] as String?,
      totalXp: (json['totalXp'] as num?)?.toInt() ?? 0,
      streak: json['streak'] is Map<String, dynamic>
          ? LearningStreak.fromJson(json['streak'] as Map<String, dynamic>)
          : const LearningStreak(),
      earnedBadgeIds:
          (json['earnedBadgeIds'] as List<dynamic>? ?? const <dynamic>[])
              .map((e) => e.toString())
              .toList(growable: false),
      mistakenQuestionIds:
          (json['mistakenQuestionIds'] as List<dynamic>? ?? const <dynamic>[])
              .map((e) => e.toString())
              .toList(growable: false),
      createdAt: createdRaw != null ? (DateTime.tryParse(createdRaw) ?? epoch) : epoch,
      lastSeenAt:
          lastSeenRaw != null ? (DateTime.tryParse(lastSeenRaw) ?? epoch) : epoch,
    );
  }

  static final RegExp _pinRegex = RegExp(r'^\d{4}$');

  /// Returns `true` when [pin] consists of exactly four numeric digits.
  static bool isValidPin(String? pin) =>
      pin != null && _pinRegex.hasMatch(pin);

  /// Deterministic non-plaintext digest for 4-digit offline PIN checks.
  static String hashPin(String pin) {
    if (!isValidPin(pin)) {
      throw ArgumentError.value(pin, 'pin', 'PIN must be exactly 4 digits.');
    }
    var hash = 0x811c9dc5;
    for (final unit in 'mindora::$pin'.codeUnits) {
      hash ^= unit;
      hash = (hash * 0x01000193) & 0xffffffff;
    }
    return hash.toRadixString(16).padLeft(8, '0');
  }

  final String id;
  final String displayName;
  final String avatarId;
  final bool isGuest;
  final String? pinHash;
  final int totalXp;
  final LearningStreak streak;
  final List<String> earnedBadgeIds;
  final List<String> mistakenQuestionIds;
  final DateTime createdAt;
  final DateTime lastSeenAt;

  HeritageAvatar get avatar => HeritageAvatars.byId(avatarId);

  bool get hasPinProtection => pinHash != null && pinHash!.isNotEmpty;

  bool verifyPin(String candidate) {
    if (!hasPinProtection) return true;
    if (!isValidPin(candidate)) return false;
    return hashPin(candidate) == pinHash;
  }

  LearnerProfile withPin(String? pin) {
    if (pin == null || pin.isEmpty) {
      return copyWith(clearPin: true);
    }
    return copyWith(pinHash: hashPin(pin));
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'displayName': displayName,
      'avatarId': avatarId,
      'isGuest': isGuest,
      'pinHash': pinHash,
      'totalXp': totalXp,
      'streak': streak.toJson(),
      'earnedBadgeIds': earnedBadgeIds,
      'mistakenQuestionIds': mistakenQuestionIds,
      'createdAt': createdAt.toUtc().toIso8601String(),
      'lastSeenAt': lastSeenAt.toUtc().toIso8601String(),
    };
  }

  LearnerProfile copyWith({
    String? id,
    String? displayName,
    String? avatarId,
    bool? isGuest,
    String? pinHash,
    bool clearPin = false,
    int? totalXp,
    LearningStreak? streak,
    List<String>? earnedBadgeIds,
    List<String>? mistakenQuestionIds,
    DateTime? createdAt,
    DateTime? lastSeenAt,
  }) {
    return LearnerProfile(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      avatarId: avatarId ?? this.avatarId,
      isGuest: isGuest ?? this.isGuest,
      pinHash: clearPin ? null : (pinHash ?? this.pinHash),
      totalXp: totalXp ?? this.totalXp,
      streak: streak ?? this.streak,
      earnedBadgeIds: earnedBadgeIds ?? this.earnedBadgeIds,
      mistakenQuestionIds: mistakenQuestionIds ?? this.mistakenQuestionIds,
      createdAt: createdAt ?? this.createdAt,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LearnerProfile &&
            other.id == id &&
            other.displayName == displayName &&
            other.avatarId == avatarId &&
            other.isGuest == isGuest &&
            other.pinHash == pinHash &&
            other.totalXp == totalXp &&
            other.streak == streak &&
            listEquals(other.earnedBadgeIds, earnedBadgeIds) &&
            listEquals(other.mistakenQuestionIds, mistakenQuestionIds) &&
            other.createdAt.toUtc() == createdAt.toUtc() &&
            other.lastSeenAt.toUtc() == lastSeenAt.toUtc());
  }

  @override
  int get hashCode => Object.hash(
        id,
        displayName,
        avatarId,
        isGuest,
        pinHash,
        totalXp,
        streak,
        Object.hashAll(earnedBadgeIds),
        Object.hashAll(mistakenQuestionIds),
        createdAt.toUtc(),
        lastSeenAt.toUtc(),
      );
}
