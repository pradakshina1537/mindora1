import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/profile_models.dart';
import '../models/quiz_models.dart';
import 'quiz_engine.dart';

/// Persists all Mindora learner progress and preferences using [SharedPreferences].
///
/// Covers learner profiles, active user ID, bookmarks, studied topics,
/// personal topic notes, quiz attempts, mistake bank records, XP, learning
/// streaks, theme mode, and timed-quiz timer seconds.
class ProgressStorageService {
  ProgressStorageService(this._prefs);

  static const String _profilesKey = 'mindora_profiles_v1';
  static const String _activeUserIdKey = 'mindora_active_user_id';
  static const String _themeModeKey = 'mindora_theme_mode';
  static const String _timerSecondsKey = 'mindora_timer_seconds';

  static const int defaultTimerSeconds = 90;

  final SharedPreferences _prefs;

  /// Initializes [ProgressStorageService] from platform [SharedPreferences].
  static Future<ProgressStorageService> init() async {
    final prefs = await SharedPreferences.getInstance();
    return ProgressStorageService(prefs);
  }

  String _userKey(String prefix, String learnerId) => '${prefix}_$learnerId';

  // --- Theme & Timer Settings ---

  String getThemeModeName() => _prefs.getString(_themeModeKey) ?? 'system';

  Future<bool> setThemeModeName(String modeName) =>
      _prefs.setString(_themeModeKey, modeName);

  int getTimerSeconds() {
    final raw = _prefs.getInt(_timerSecondsKey) ?? defaultTimerSeconds;
    return raw.clamp(15, 600);
  }

  Future<bool> setTimerSeconds(int seconds) =>
      _prefs.setInt(_timerSecondsKey, seconds.clamp(15, 600));

  // --- Profiles & Active User ID ---

  String? getActiveUserId() => _prefs.getString(_activeUserIdKey);

  Future<bool> setActiveUserId(String? learnerId) {
    if (learnerId == null || learnerId.isEmpty) {
      return _prefs.remove(_activeUserIdKey);
    }
    return _prefs.setString(_activeUserIdKey, learnerId);
  }

  List<LearnerProfile> loadProfiles() {
    final raw = _prefs.getString(_profilesKey);
    if (raw == null || raw.isEmpty) return const <LearnerProfile>[];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(LearnerProfile.fromJson)
        .toList(growable: false);
  }

  Future<bool> saveProfiles(List<LearnerProfile> profiles) {
    final encoded = jsonEncode(
      profiles.map((p) => p.toJson()).toList(growable: false),
    );
    return _prefs.setString(_profilesKey, encoded);
  }

  Future<void> upsertProfile(LearnerProfile profile) async {
    final profiles = loadProfiles().toList();
    final idx = profiles.indexWhere((p) => p.id == profile.id);
    if (idx >= 0) {
      profiles[idx] = profile;
    } else {
      profiles.add(profile);
    }
    await saveProfiles(profiles);
  }

  Future<void> deleteProfile(String learnerId) async {
    final profiles =
        loadProfiles().where((p) => p.id != learnerId).toList(growable: false);
    await saveProfiles(profiles);
    if (getActiveUserId() == learnerId) {
      await setActiveUserId(profiles.isNotEmpty ? profiles.first.id : null);
    }
  }

  // --- Bookmarks ---

  Set<String> loadBookmarks(String learnerId) {
    final list = _prefs.getStringList(_userKey('mindora_bookmarks', learnerId));
    return list?.toSet() ?? <String>{};
  }

  Future<bool> saveBookmarks(String learnerId, Set<String> topicIds) {
    return _prefs.setStringList(
      _userKey('mindora_bookmarks', learnerId),
      topicIds.toList(growable: false),
    );
  }

  Future<bool> toggleBookmark(String learnerId, String topicId) async {
    final bookmarks = loadBookmarks(learnerId);
    final added = bookmarks.add(topicId);
    if (!added) {
      bookmarks.remove(topicId);
    }
    await saveBookmarks(learnerId, bookmarks);
    return added;
  }

  // --- Studied Topics ---

  Set<String> loadStudiedTopicIds(String learnerId) {
    final list =
        _prefs.getStringList(_userKey('mindora_studied_topics', learnerId));
    return list?.toSet() ?? <String>{};
  }

  Future<bool> markTopicStudied(String learnerId, String topicId) {
    final studied = loadStudiedTopicIds(learnerId)..add(topicId);
    return _prefs.setStringList(
      _userKey('mindora_studied_topics', learnerId),
      studied.toList(growable: false),
    );
  }

  // --- Personal Topic Notes ---

  Map<String, String> loadTopicNotes(String learnerId) {
    final raw = _prefs.getString(_userKey('mindora_topic_notes', learnerId));
    if (raw == null || raw.isEmpty) return <String, String>{};
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map((key, value) => MapEntry(key, value.toString()));
  }

  String getTopicNote(String learnerId, String topicId) {
    return loadTopicNotes(learnerId)[topicId] ?? '';
  }

  Future<bool> saveTopicNote(
    String learnerId,
    String topicId,
    String note,
  ) {
    final notes = loadTopicNotes(learnerId);
    if (note.trim().isEmpty) {
      notes.remove(topicId);
    } else {
      notes[topicId] = note;
    }
    return _prefs.setString(
      _userKey('mindora_topic_notes', learnerId),
      jsonEncode(notes),
    );
  }

  // --- Quiz Attempts ---

  List<QuizAttempt> loadQuizAttempts(String learnerId) {
    final raw = _prefs.getString(_userKey('mindora_quiz_attempts', learnerId));
    if (raw == null || raw.isEmpty) return const <QuizAttempt>[];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(QuizAttempt.fromJson)
        .toList(growable: false);
  }

  Future<bool> recordQuizAttempt(String learnerId, QuizAttempt attempt) {
    final attempts = loadQuizAttempts(learnerId).toList()..add(attempt);
    return _prefs.setString(
      _userKey('mindora_quiz_attempts', learnerId),
      jsonEncode(attempts.map((a) => a.toJson()).toList(growable: false)),
    );
  }

  // --- Mistake Bank ---

  List<MistakenQuestionRecord> loadMistakes(String learnerId) {
    final raw = _prefs.getString(_userKey('mindora_mistakes', learnerId));
    if (raw == null || raw.isEmpty) return const <MistakenQuestionRecord>[];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(MistakenQuestionRecord.fromJson)
        .toList(growable: false);
  }

  Future<bool> saveMistakes(
    String learnerId,
    List<MistakenQuestionRecord> records,
  ) {
    return _prefs.setString(
      _userKey('mindora_mistakes', learnerId),
      jsonEncode(records.map((r) => r.toJson()).toList(growable: false)),
    );
  }

  Set<String> getUnresolvedMistakeIds(String learnerId) {
    return loadMistakes(learnerId)
        .where((m) => !m.resolved)
        .map((m) => m.questionId)
        .toSet();
  }

  Future<void> recordMistake(
    String learnerId,
    MistakenQuestionRecord entry,
  ) async {
    final records = loadMistakes(learnerId).toList();
    final idx = records.indexWhere((r) => r.questionId == entry.questionId);
    if (idx >= 0) {
      records[idx] = records[idx].recordRepeatMistake(
        selectedIndex: entry.selectedOptionIndex,
        at: entry.lastMistakenAt,
      );
    } else {
      records.add(entry);
    }
    await saveMistakes(learnerId, records);
  }

  Future<void> resolveMistake(String learnerId, String questionId) async {
    final records = loadMistakes(learnerId).toList();
    final idx = records.indexWhere((r) => r.questionId == questionId);
    if (idx >= 0) {
      records[idx] = records[idx].markResolved();
      await saveMistakes(learnerId, records);
    }
  }

  // --- XP & Streaks ---

  int getXp(String learnerId) =>
      _prefs.getInt(_userKey('mindora_xp', learnerId)) ?? 0;

  Future<int> setXp(String learnerId, int xp) async {
    final safeXp = xp < 0 ? 0 : xp;
    await _prefs.setInt(_userKey('mindora_xp', learnerId), safeXp);
    await _syncProfileStats(learnerId, totalXp: safeXp);
    return safeXp;
  }

  Future<int> addXp(String learnerId, int delta) =>
      setXp(learnerId, getXp(learnerId) + delta);

  LearningStreak loadStreak(String learnerId) {
    final raw = _prefs.getString(_userKey('mindora_streak', learnerId));
    if (raw == null || raw.isEmpty) return const LearningStreak();
    return LearningStreak.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<bool> saveStreak(String learnerId, LearningStreak streak) async {
    final ok = await _prefs.setString(
      _userKey('mindora_streak', learnerId),
      jsonEncode(streak.toJson()),
    );
    await _syncProfileStats(learnerId, streak: streak);
    return ok;
  }

  Future<LearningStreak> recordStudyActivity(
    String learnerId,
    DateTime date,
  ) async {
    final updated = loadStreak(learnerId).recordActivity(date);
    await saveStreak(learnerId, updated);
    return updated;
  }

  /// Persists a full [QuizSessionResult] across attempts, mistakes, XP, and streaks.
  Future<void> applyQuizResult(
    String learnerId,
    QuizSessionResult result, {
    List<QuizQuestion> questions = const <QuizQuestion>[],
  }) async {
    await recordQuizAttempt(learnerId, result.attempt);

    final questionMap = {for (final q in questions) q.id: q};
    for (final wrongId in result.attempt.mistakenQuestionIds) {
      final q = questionMap[wrongId];
      await recordMistake(
        learnerId,
        MistakenQuestionRecord(
          questionId: wrongId,
          topicId: q?.topicId ?? result.attempt.topicId,
          selectedOptionIndex: result.attempt.answersByQuestionId[wrongId],
          correctOptionIndex: q?.correctOptionIndex ?? 0,
          lastMistakenAt: result.attempt.completedAt,
        ),
      );
    }

    for (final resolvedId in result.resolvedQuestionIds) {
      await resolveMistake(learnerId, resolvedId);
    }

    await addXp(learnerId, result.xpEarned);
    await recordStudyActivity(learnerId, result.attempt.completedAt);
  }

  /// Resets all study & quiz progress for [learnerId] while keeping the profile.
  Future<void> resetUserProgress(String learnerId) async {
    await _prefs.remove(_userKey('mindora_bookmarks', learnerId));
    await _prefs.remove(_userKey('mindora_studied_topics', learnerId));
    await _prefs.remove(_userKey('mindora_topic_notes', learnerId));
    await _prefs.remove(_userKey('mindora_quiz_attempts', learnerId));
    await _prefs.remove(_userKey('mindora_mistakes', learnerId));
    await _prefs.setInt(_userKey('mindora_xp', learnerId), 0);
    await saveStreak(learnerId, const LearningStreak(streakShields: 1));
    await _syncProfileStats(
      learnerId,
      totalXp: 0,
      streak: const LearningStreak(streakShields: 1),
    );
  }

  Future<void> _syncProfileStats(
    String learnerId, {
    int? totalXp,
    LearningStreak? streak,
  }) async {
    final profiles = loadProfiles().toList();
    final idx = profiles.indexWhere((p) => p.id == learnerId);
    if (idx < 0) return;

    final updated = profiles[idx].copyWith(
      totalXp: totalXp ?? profiles[idx].totalXp,
      streak: streak ?? profiles[idx].streak,
      mistakenQuestionIds: getUnresolvedMistakeIds(learnerId).toList(),
      lastSeenAt: DateTime.now().toUtc(),
    );
    profiles[idx] = updated;
    await saveProfiles(profiles);
  }
}
