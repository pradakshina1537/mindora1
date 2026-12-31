import 'package:flutter/foundation.dart';

import 'heritage_avatar.dart';

/// Represents a ranked entry on Mindora's local heritage scoreboard.
@immutable
class ScoreboardEntry {
  const ScoreboardEntry({
    required this.id,
    required this.learnerId,
    required this.displayName,
    this.avatarId = 'scribe',
    this.isGuest = false,
    required this.score,
    this.accuracyPercent = 0,
    this.quizzesCompleted = 0,
    this.streakDays = 0,
    required this.recordedAt,
  });

  factory ScoreboardEntry.fromJson(Map<String, dynamic> json) {
    return ScoreboardEntry(
      id: json['id'] as String? ?? '',
      learnerId: json['learnerId'] as String? ?? '',
      displayName: json['displayName'] as String? ?? 'Learner',
      avatarId: json['avatarId'] as String? ?? 'scribe',
      isGuest: json['isGuest'] as bool? ?? false,
      score: (json['score'] as num?)?.toInt() ?? 0,
      accuracyPercent: (json['accuracyPercent'] as num?)?.toDouble() ?? 0.0,
      quizzesCompleted: (json['quizzesCompleted'] as num?)?.toInt() ?? 0,
      streakDays: (json['streakDays'] as num?)?.toInt() ?? 0,
      recordedAt: DateTime.tryParse(json['recordedAt'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
    );
  }

  final String id;
  final String learnerId;
  final String displayName;
  final String avatarId;
  final bool isGuest;
  final int score;
  final double accuracyPercent;
  final int quizzesCompleted;
  final int streakDays;
  final DateTime recordedAt;

  HeritageAvatar get avatar => HeritageAvatars.byId(avatarId);

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'learnerId': learnerId,
      'displayName': displayName,
      'avatarId': avatarId,
      'isGuest': isGuest,
      'score': score,
      'accuracyPercent': accuracyPercent,
      'quizzesCompleted': quizzesCompleted,
      'streakDays': streakDays,
      'recordedAt': recordedAt.toUtc().toIso8601String(),
    };
  }

  ScoreboardEntry copyWith({
    String? id,
    String? learnerId,
    String? displayName,
    String? avatarId,
    bool? isGuest,
    int? score,
    double? accuracyPercent,
    int? quizzesCompleted,
    int? streakDays,
    DateTime? recordedAt,
  }) {
    return ScoreboardEntry(
      id: id ?? this.id,
      learnerId: learnerId ?? this.learnerId,
      displayName: displayName ?? this.displayName,
      avatarId: avatarId ?? this.avatarId,
      isGuest: isGuest ?? this.isGuest,
      score: score ?? this.score,
      accuracyPercent: accuracyPercent ?? this.accuracyPercent,
      quizzesCompleted: quizzesCompleted ?? this.quizzesCompleted,
      streakDays: streakDays ?? this.streakDays,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ScoreboardEntry &&
            other.id == id &&
            other.learnerId == learnerId &&
            other.displayName == displayName &&
            other.avatarId == avatarId &&
            other.isGuest == isGuest &&
            other.score == score &&
            other.accuracyPercent == accuracyPercent &&
            other.quizzesCompleted == quizzesCompleted &&
            other.streakDays == streakDays &&
            other.recordedAt.toUtc() == recordedAt.toUtc());
  }

  @override
  int get hashCode => Object.hash(
        id,
        learnerId,
        displayName,
        avatarId,
        isGuest,
        score,
        accuracyPercent,
        quizzesCompleted,
        streakDays,
        recordedAt.toUtc(),
      );
}
