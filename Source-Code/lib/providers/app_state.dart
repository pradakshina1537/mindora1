import 'package:material_ui/material_ui.dart';

import '../data/heritage_topic_data.dart';
import '../models/heritage_models.dart';
import '../models/profile_models.dart';
import '../models/quiz_models.dart';
import '../services/progress_storage_service.dart';
import '../services/quiz_engine.dart';

/// Central application state coordinator hydrated from [ProgressStorageService].
class AppState extends ChangeNotifier {
  AppState({
    required this.storage,
    this.quizEngine = const QuizEngine(),
  });

  final ProgressStorageService storage;
  final QuizEngine quizEngine;

  bool _hydrated = false;
  ThemeMode _themeMode = ThemeMode.system;
  int _timerSeconds = ProgressStorageService.defaultTimerSeconds;
  List<LearnerProfile> _profiles = const <LearnerProfile>[];
  LearnerProfile? _activeProfile;
  String? _authError;

  // Per-active-user progress
  Set<String> _bookmarks = <String>{};
  Set<String> _studiedTopicIds = <String>{};
  Map<String, String> _topicNotes = <String, String>{};
  List<QuizAttempt> _quizAttempts = const <QuizAttempt>[];
  List<MistakenQuestionRecord> _mistakes = const <MistakenQuestionRecord>[];
  int _xp = 0;
  LearningStreak _streak = const LearningStreak();

  // Live filtering state
  String _searchQuery = '';
  String? _selectedCategoryId;
  bool _onlyBookmarked = false;
  bool _onlyUnstudied = false;

  bool get isHydrated => _hydrated;
  ThemeMode get themeMode => _themeMode;
  int get timerSeconds => _timerSeconds;
  List<LearnerProfile> get profiles => _profiles;
  LearnerProfile? get activeProfile => _activeProfile;
  bool get isSignedIn => _activeProfile != null;
  bool get isGuestSession => _activeProfile?.isGuest ?? false;
  String? get authError => _authError;

  Set<String> get bookmarks => Set<String>.unmodifiable(_bookmarks);
  Set<String> get studiedTopicIds => Set<String>.unmodifiable(_studiedTopicIds);
  Map<String, String> get topicNotes =>
      Map<String, String>.unmodifiable(_topicNotes);
  List<QuizAttempt> get quizAttempts => _quizAttempts;
  List<MistakenQuestionRecord> get mistakes => _mistakes;
  Set<String> get unresolvedMistakeIds => _mistakes
      .where((m) => !m.resolved)
      .map((m) => m.questionId)
      .toSet();
  int get xp => _xp;
  LearningStreak get streak => _streak;

  String get searchQuery => _searchQuery;
  String? get selectedCategoryId => _selectedCategoryId;
  bool get onlyBookmarked => _onlyBookmarked;
  bool get onlyUnstudied => _onlyUnstudied;

  /// Hydrates preferences, saved profiles, and active learner progress.
  Future<void> hydrate({bool autoGuestFallback = false}) async {
    _themeMode = _parseThemeMode(storage.getThemeModeName());
    _timerSeconds = storage.getTimerSeconds();
    _profiles = storage.loadProfiles();

    final activeId = storage.getActiveUserId();
    LearnerProfile? matched;
    if (activeId != null) {
      for (final p in _profiles) {
        if (p.id == activeId) {
          matched = p;
          break;
        }
      }
    }

    if (matched == null && autoGuestFallback) {
      await signInAsGuest();
      _hydrated = true;
      notifyListeners();
      return;
    }

    _activeProfile = matched;
    _loadActiveUserProgress();
    _hydrated = true;
    notifyListeners();
  }

  void _loadActiveUserProgress() {
    final profile = _activeProfile;
    if (profile == null) {
      _bookmarks = <String>{};
      _studiedTopicIds = <String>{};
      _topicNotes = <String, String>{};
      _quizAttempts = const <QuizAttempt>[];
      _mistakes = const <MistakenQuestionRecord>[];
      _xp = 0;
      _streak = const LearningStreak();
      return;
    }

    _bookmarks = storage.loadBookmarks(profile.id);
    _studiedTopicIds = storage.loadStudiedTopicIds(profile.id);
    _topicNotes = storage.loadTopicNotes(profile.id);
    _quizAttempts = storage.loadQuizAttempts(profile.id);
    _mistakes = storage.loadMistakes(profile.id);
    _xp = storage.getXp(profile.id);
    _streak = storage.loadStreak(profile.id);
  }

  ThemeMode _parseThemeMode(String name) {
    return switch (name) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  // --- Authentication & Profile Switching ---

  /// Signs in using an existing or newly created offline guest profile.
  Future<LearnerProfile> signInAsGuest({
    String displayName = 'Guest Explorer',
    String avatarId = 'cartographer',
  }) async {
    _authError = null;
    LearnerProfile? existingGuest;
    for (final p in _profiles) {
      if (p.isGuest) {
        existingGuest = p;
        break;
      }
    }

    final guest = existingGuest ??
        LearnerProfile.guest(
          displayName: displayName,
          avatarId: avatarId,
        );

    if (existingGuest == null) {
      await storage.upsertProfile(guest);
      _profiles = storage.loadProfiles();
    }

    await storage.setActiveUserId(guest.id);
    _activeProfile = guest;
    _loadActiveUserProgress();
    notifyListeners();
    return guest;
  }

  /// Creates a new learner profile with optional 4-digit PIN protection.
  Future<LearnerProfile> createProfile({
    required String displayName,
    String avatarId = 'scribe',
    String? pin,
    bool signIn = true,
  }) async {
    _authError = null;
    final cleanName = displayName.trim();
    if (cleanName.isEmpty) {
      throw ArgumentError.value(displayName, 'displayName', 'Name required.');
    }

    final id = 'learner-${DateTime.now().microsecondsSinceEpoch}';
    final profile = LearnerProfile.create(
      id: id,
      displayName: cleanName,
      avatarId: avatarId,
      pin: pin?.trim().isEmpty ?? true ? null : pin!.trim(),
    );

    await storage.upsertProfile(profile);
    _profiles = storage.loadProfiles();

    if (signIn) {
      await storage.setActiveUserId(profile.id);
      _activeProfile = profile;
      _loadActiveUserProgress();
    }
    notifyListeners();
    return profile;
  }

  /// Attempts sign-in for [profileId], verifying its 4-digit PIN when set.
  Future<bool> signInWithProfile(String profileId, {String? pin}) async {
    LearnerProfile? target;
    for (final p in _profiles) {
      if (p.id == profileId) {
        target = p;
        break;
      }
    }
    if (target == null) {
      _authError = 'Profile not found.';
      notifyListeners();
      return false;
    }

    if (target.hasPinProtection && !target.verifyPin((pin ?? '').trim())) {
      _authError = 'Incorrect 4-digit PIN.';
      notifyListeners();
      return false;
    }

    _authError = null;
    await storage.setActiveUserId(target.id);
    _activeProfile = target;
    _loadActiveUserProgress();
    notifyListeners();
    return true;
  }

  /// Signs out of the active learner session while keeping saved profiles.
  Future<void> signOut() async {
    _authError = null;
    await storage.setActiveUserId(null);
    _activeProfile = null;
    _loadActiveUserProgress();
    notifyListeners();
  }

  void clearAuthError() {
    if (_authError != null) {
      _authError = null;
      notifyListeners();
    }
  }

  // --- Live Topic & Fact Filtering ---

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void setSelectedCategory(String? categoryId) {
    final normalized = (categoryId == null || categoryId.isEmpty)
        ? null
        : categoryId;
    if (_selectedCategoryId == normalized) return;
    _selectedCategoryId = normalized;
    notifyListeners();
  }

  void setOnlyBookmarked(bool value) {
    if (_onlyBookmarked == value) return;
    _onlyBookmarked = value;
    notifyListeners();
  }

  void setOnlyUnstudied(bool value) {
    if (_onlyUnstudied == value) return;
    _onlyUnstudied = value;
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedCategoryId = null;
    _onlyBookmarked = false;
    _onlyUnstudied = false;
    notifyListeners();
  }

  /// Returns curated topics matching active category, bookmark, studied,
  /// and live text search filters across both topics and nested [LearningFact]s.
  List<HeritageTopic> get filteredTopics {
    final q = _searchQuery.trim().toLowerCase();
    return HeritageTopicData.topics.where((topic) {
      if (_selectedCategoryId != null &&
          topic.categoryId != _selectedCategoryId) {
        return false;
      }
      if (_onlyBookmarked && !_bookmarks.contains(topic.id)) {
        return false;
      }
      if (_onlyUnstudied && _studiedTopicIds.contains(topic.id)) {
        return false;
      }
      if (q.isEmpty) return true;
      return _topicMatchesQuery(topic, q);
    }).toList(growable: false);
  }

  /// Returns all [LearningFact] items matching the current query and category.
  List<LearningFact> get filteredFacts {
    final q = _searchQuery.trim().toLowerCase();
    final matchingTopicIds = filteredTopics.map((t) => t.id).toSet();
    return HeritageTopicData.facts.where((fact) {
      if (!matchingTopicIds.contains(fact.topicId)) {
        return false;
      }
      if (q.isEmpty) return true;
      return _factMatchesQuery(fact, q);
    }).toList(growable: false);
  }

  bool _topicMatchesQuery(HeritageTopic topic, String q) {
    if (topic.title.toLowerCase().contains(q) ||
        topic.region.toLowerCase().contains(q) ||
        topic.era.toLowerCase().contains(q) ||
        topic.summary.toLowerCase().contains(q) ||
        topic.factText.toLowerCase().contains(q) ||
        topic.example.toLowerCase().contains(q) ||
        topic.historicalContext.toLowerCase().contains(q) ||
        topic.tags.any((tag) => tag.toLowerCase().contains(q))) {
      return true;
    }
    return topic.facts.any((fact) => _factMatchesQuery(fact, q));
  }

  bool _factMatchesQuery(LearningFact fact, String q) {
    return fact.title.toLowerCase().contains(q) ||
        fact.region.toLowerCase().contains(q) ||
        fact.era.toLowerCase().contains(q) ||
        fact.summary.toLowerCase().contains(q) ||
        fact.factText.toLowerCase().contains(q) ||
        fact.example.toLowerCase().contains(q) ||
        fact.historicalContext.toLowerCase().contains(q) ||
        fact.tags.any((tag) => tag.toLowerCase().contains(q));
  }

  /// Deterministic daily spotlight topic cycling cleanly across the catalog.
  HeritageTopic spotlightTopic({DateTime? date}) {
    final day = (date ?? DateTime.now()).toUtc();
    final dayNumber =
        day.difference(DateTime.utc(2026, 1, 1)).inDays.abs();
    final topics = HeritageTopicData.topics;
    return topics[dayNumber % topics.length];
  }

  // --- User Actions & Persistence ---

  bool isBookmarked(String topicId) => _bookmarks.contains(topicId);

  bool isStudied(String topicId) => _studiedTopicIds.contains(topicId);

  String noteForTopic(String topicId) => _topicNotes[topicId] ?? '';

  List<HeritageTopic> get bookmarkedTopics => HeritageTopicData.topics
      .where((t) => _bookmarks.contains(t.id))
      .toList(growable: false);

  Future<void> toggleBookmark(String topicId) async {
    final uid = _activeProfile?.id;
    if (uid == null) return;
    await storage.toggleBookmark(uid, topicId);
    _bookmarks = storage.loadBookmarks(uid);
    notifyListeners();
  }

  Future<void> markTopicStudied(String topicId, {DateTime? at}) async {
    final uid = _activeProfile?.id;
    if (uid == null) return;
    final alreadyStudied = _studiedTopicIds.contains(topicId);
    await storage.markTopicStudied(uid, topicId);
    if (!alreadyStudied) {
      await storage.addXp(uid, 10);
    }
    await storage.recordStudyActivity(uid, at ?? DateTime.now());
    _refreshActiveSnapshot(uid);
    notifyListeners();
  }

  Future<void> saveTopicNote(String topicId, String note) async {
    final uid = _activeProfile?.id;
    if (uid == null) return;
    await storage.saveTopicNote(uid, topicId, note);
    _topicNotes = storage.loadTopicNotes(uid);
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    await storage.setThemeModeName(mode.name);
    notifyListeners();
  }

  Future<void> cycleThemeMode() {
    final next = switch (_themeMode) {
      ThemeMode.system => ThemeMode.light,
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.system,
    };
    return setThemeMode(next);
  }

  Future<void> setTimerSeconds(int seconds) async {
    final clamped = seconds.clamp(15, 600);
    _timerSeconds = clamped;
    await storage.setTimerSeconds(clamped);
    notifyListeners();
  }

  Future<QuizSessionResult?> submitQuizAttempt({
    required String categoryId,
    String topicId = '',
    required QuizMode mode,
    required QuizDifficulty difficulty,
    required List<QuizQuestion> questions,
    required Map<String, int> answersByQuestionId,
    int durationSeconds = 0,
    int? timeLimitSeconds,
    DateTime? completedAt,
  }) async {
    final uid = _activeProfile?.id;
    if (uid == null) return null;

    final result = quizEngine.evaluateAttempt(
      attemptId: 'att-${DateTime.now().microsecondsSinceEpoch}',
      learnerId: uid,
      topicId: topicId,
      categoryId: categoryId,
      mode: mode,
      difficulty: difficulty,
      questions: questions,
      answersByQuestionId: answersByQuestionId,
      durationSeconds: durationSeconds,
      timeLimitSeconds: timeLimitSeconds,
      completedAt: completedAt,
    );

    await storage.applyQuizResult(uid, result, questions: questions);
    _refreshActiveSnapshot(uid);
    notifyListeners();
    return result;
  }

  void _refreshActiveSnapshot(String uid) {
    _profiles = storage.loadProfiles();
    for (final p in _profiles) {
      if (p.id == uid) {
        _activeProfile = p;
        break;
      }
    }
    _loadActiveUserProgress();
  }
}
