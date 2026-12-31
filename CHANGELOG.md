# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [966cb32] - 2026-12-31 12:53:20 IST

- **Progression**: `e7f68a6` --> `cfa1561` --> `966cb32`
- **Old Commit Hash**: `e7f68a6` (changelog commit: `cfa1561`)
- **New Commit Hash**: `966cb32`
- **Timestamp (IST)**: `2026-12-31 12:53:20 IST`
- **Commit Message**: `chore(cleanup): remove obsolete explore_tab.dart from git index`

### Progression Summary
Removed obsolete explore_tab.dart from version control after ExploreScreen superseded it.
Restored line-ending consistency across model files and pushed final clean state to origin/main.

### Keylogger Report
Keylogger log files are present in setup/keylogger/Windows/logs/.
Keylogger log contents were not read per repository workflow rules.

---

## [e7f68a6] - 2026-12-31 12:51:56 IST

- **Progression**: `c79bf45` --> `e796593` --> `e7f68a6`
- **Old Commit Hash**: `c79bf45` (changelog commit: `e796593`)
- **New Commit Hash**: `e7f68a6`
- **Timestamp (IST)**: `2026-12-31 12:51:56 IST`
- **Commit Message**: `chore(logs): push keylogger session prompt logs`

### Progression Summary
Committed Windows keylogger session logs in setup/keylogger/Windows/logs/ per user request.
Verified release APK includes adaptive Mindora launcher icons and localhost:8080 web preview is serving.
Pushed all final commits to origin/main.

### Keylogger Report
Committed keylogger log files in setup/keylogger/Windows/logs/.
Keylogger log contents were not read per repository workflow rules.

---

## [c79bf45] - 2026-12-31 12:51:29 IST

- **Progression**: `f84048b` --> `30361d8` --> `c79bf45`
- **Old Commit Hash**: `f84048b` (changelog commit: `30361d8`)
- **New Commit Hash**: `c79bf45`
- **Timestamp (IST)**: `2026-12-31 12:51:29 IST`
- **Commit Message**: `docs(readme): document Mindora app id 245, flow, end users, and release artifacts`

### Progression Summary
Updated README.md for Mindora (App ID 245) detailing description, target end users, technical flow, key features, and project structure.
Documented flutter analyze, 46/46 flutter test pass, release APK/AAB outputs, and web release build.

### Keylogger Report
Keylogger log files are present in setup/keylogger/Windows/logs/.
Keylogger log contents were not read per repository workflow rules.

---

## [f84048b] - 2026-12-31 12:41:51 IST

- **Progression**: `e18a46d` --> `632f181` --> `f84048b`
- **Old Commit Hash**: `e18a46d` (changelog commit: `632f181`)
- **New Commit Hash**: `f84048b`
- **Timestamp (IST)**: `2026-12-31 12:41:51 IST`
- **Commit Message**: `test(ui): add comprehensive 8+ screen widget tests and routing suite`

### Progression Summary
Added all_screens_test.dart covering LoginScreen, QuizRunnerScreen, QuizResultScreen, ScoreboardScreen, ProgressScreen, SavedSettingsScreen, and custom-painted charts.
Updated widget_test.dart and home_shell_test.dart; verified flutter analyze (0 issues) and 46/46 tests pass.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [e18a46d] - 2026-12-31 12:41:50 IST

- **Progression**: `26ca391` --> `cf0f39d` --> `e18a46d`
- **Old Commit Hash**: `26ca391` (changelog commit: `cf0f39d`)
- **New Commit Hash**: `e18a46d`
- **Timestamp (IST)**: `2026-12-31 12:41:50 IST`
- **Commit Message**: `feat(ui): build LoginScreen and wire reactive MindoraApp routing`

### Progression Summary
Implemented LoginScreen with MindoraLogo.loginHero, 10-avatar selector, optional 4-digit PIN protection, saved profile unlock dialog, and guest mode.
Wired MindoraApp and main.dart to hydrate AppState, apply ThemeMode, and switch reactively between LoginScreen and HomeShell.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [26ca391] - 2026-12-31 12:38:15 IST

- **Progression**: `4457425` --> `26708f0` --> `26ca391`
- **Old Commit Hash**: `4457425` (changelog commit: `26708f0`)
- **New Commit Hash**: `26ca391`
- **Timestamp (IST)**: `2026-12-31 12:38:15 IST`
- **Commit Message**: `feat(ui): build SavedSettingsScreen and wire Scoreboard, Progress, Saved in HomeShell`

### Progression Summary
Implemented SavedSettingsScreen with profile summary, bookmarked topics, mistake bank & flashcard launchers, ThemeMode switcher, timer selector, export, sign out, and reset dialog.
Wired ScoreboardScreen, ProgressScreen, and SavedSettingsScreen into HomeShell and removed obsolete saved_tab.dart.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [4457425] - 2026-12-31 12:38:14 IST

- **Progression**: `964d833` --> `e728c4b` --> `4457425`
- **Old Commit Hash**: `964d833` (changelog commit: `e728c4b`)
- **New Commit Hash**: `4457425`
- **Timestamp (IST)**: `2026-12-31 12:38:14 IST`
- **Commit Message**: `feat(ui): build ScoreboardScreen and ProgressScreen with charts and badges`

### Progression Summary
Implemented ScoreboardScreen with XP rank progress card, SegmentedButton leaderboard (XP/Accuracy/Quizzes), top runs, and unlocked/locked badges grid.
Implemented ProgressScreen with metric cards, 10-attempt ScoreTrendChart, CategoryMasteryCard breakdown, and recent quiz history.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [964d833] - 2026-12-31 12:37:16 IST

- **Progression**: `8f00838` --> `16f5249` --> `964d833`
- **Old Commit Hash**: `8f00838` (changelog commit: `16f5249`)
- **New Commit Hash**: `964d833`
- **Timestamp (IST)**: `2026-12-31 12:37:16 IST`
- **Commit Message**: `feat(ui): build custom-painted ScoreTrendChart and CategoryMasteryCard`

### Progression Summary
Built ScoreTrendChart with CustomPainter rendering recent quiz accuracy polylines, gradient fill, and 0/50/100% guides.
Built CategoryMasteryCard with a custom-painted radial mastery arc ring and topic study counts.
Verified static analysis passes cleanly.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [8f00838] - 2026-12-31 12:36:38 IST

- **Progression**: `462396a` --> `5a6e7ef` --> `8f00838`
- **Old Commit Hash**: `462396a` (changelog commit: `5a6e7ef`)
- **New Commit Hash**: `8f00838`
- **Timestamp (IST)**: `2026-12-31 12:36:38 IST`
- **Commit Message**: `feat(ui): build QuizRunnerScreen and QuizResultScreen with review and retry`

### Progression Summary
Implemented QuizRunnerScreen with progress bar, live streak badge, optional per-question countdown timer, collapsible fact clue toggle, FeedbackBanner, and pinned Next/View Results bar.
Implemented QuizResultScreen with itemized XP breakdown, formatted duration, personal best comparison, expandable answer review tiles, and Retry Missed Questions.
Replaced temporary quiz_session_screen.dart and wired QuizSetupScreen and TopicDetailScreen.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [462396a] - 2026-12-31 12:36:38 IST

- **Progression**: `fd61eeb` --> `a682113` --> `462396a`
- **Old Commit Hash**: `fd61eeb` (changelog commit: `a682113`)
- **New Commit Hash**: `462396a`
- **Timestamp (IST)**: `2026-12-31 12:36:38 IST`
- **Commit Message**: `feat(state): add itemized XP breakdown, heritage badges, rank, and progress reset`

### Progression Summary
Added QuizXpBreakdown to QuizEngine for itemized score, accuracy, streak, mode, and difficulty XP reporting.
Created HeritageBadgesData catalog and added scholar rank, overall accuracy, personal best, study summary export, and progress reset to AppState and ProgressStorageService.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [fd61eeb] - 2026-12-31 12:34:11 IST

- **Progression**: `919e777` --> `43804aa` --> `fd61eeb`
- **Old Commit Hash**: `919e777` (changelog commit: `43804aa`)
- **New Commit Hash**: `fd61eeb`
- **Timestamp (IST)**: `2026-12-31 12:34:11 IST`
- **Commit Message**: `test(ui): add widget tests for Explore, TopicDetail, Flashcards, QuizSetup, and FeedbackBanner`

### Progression Summary
Added learning_flows_test.dart covering Prompts 16-20 across ExploreScreen, TopicDetailScreen, FlashcardsScreen, QuizSetupScreen, and FeedbackBanner.
Verified flutter analyze (0 issues) and all 41 tests pass, then pushed to origin/main.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [919e777] - 2026-12-31 12:34:10 IST

- **Progression**: `347eedd` --> `87bf80c` --> `919e777`
- **Old Commit Hash**: `347eedd` (changelog commit: `87bf80c`)
- **New Commit Hash**: `919e777`
- **Timestamp (IST)**: `2026-12-31 12:34:10 IST`
- **Commit Message**: `fix(ui): make ExploreScreen standalone-reactive and FeedbackBanner text-testable`

### Progression Summary
Wrapped ExploreScreen in ListenableBuilder so standalone renders react immediately to AppState filter updates.
Updated FeedbackBanner answer-reveal layout with Wrap and Text widgets for clean wrapping and testability.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [347eedd] - 2026-12-31 12:31:40 IST

- **Progression**: `2d0e697` --> `44bc525` --> `347eedd`
- **Old Commit Hash**: `2d0e697` (changelog commit: `44bc525`)
- **New Commit Hash**: `347eedd`
- **Timestamp (IST)**: `2026-12-31 12:31:40 IST`
- **Commit Message**: `feat(ui): build ExploreScreen and wire Prompt 16-20 screens into HomeShell`

### Progression Summary
Built ExploreScreen with live topic/fact/era search, category and era filter chips, Saved/Studied pills, DailySpotlightCard, and Flashcards Deck Launcher.
Removed obsolete explore_tab.dart and wired ExploreScreen, TopicDetailScreen, FlashcardsScreen, and QuizSetupScreen into HomeShell and SavedTab.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [2d0e697] - 2026-12-31 12:31:40 IST

- **Progression**: `c083e25` --> `6e548e9` --> `2d0e697`
- **Old Commit Hash**: `c083e25` (changelog commit: `6e548e9`)
- **New Commit Hash**: `2d0e697`
- **Timestamp (IST)**: `2026-12-31 12:31:40 IST`
- **Commit Message**: `feat(ui): build QuizSetupScreen with mode, tier, and count controls`

### Progression Summary
Implemented QuizSetupScreen supporting Mixed or per-category pools, Practice/Timed/Mistake Review modes, and Easy/Medium/Hard tiers.
Added 10/20/30 count chips, Slider control, live pool counter, and pinned Start Quiz button.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [c083e25] - 2026-12-31 12:31:39 IST

- **Progression**: `3f6e666` --> `187249d` --> `c083e25`
- **Old Commit Hash**: `3f6e666` (changelog commit: `187249d`)
- **New Commit Hash**: `c083e25`
- **Timestamp (IST)**: `2026-12-31 12:31:39 IST`
- **Commit Message**: `feat(ui): build TopicDetailScreen with FactExampleTiles, notes, and pinned bar`

### Progression Summary
Implemented TopicDetailScreen with FactExampleTile cards showing facts, real-world examples, and historical context.
Added top bookmark toggle, collapsible personal study notes persisted per topic, and a pinned Studied/Flashcards/Topic Quiz bottom bar.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [3f6e666] - 2026-12-31 12:29:09 IST

- **Progression**: `b9ff315` --> `132f643` --> `3f6e666`
- **Old Commit Hash**: `b9ff315` (changelog commit: `132f643`)
- **New Commit Hash**: `3f6e666`
- **Timestamp (IST)**: `2026-12-31 12:29:09 IST`
- **Commit Message**: `feat(ui): build FlashcardsScreen and QuizSessionScreen with spaced repetition`

### Progression Summary
Implemented FlashcardsScreen with 3D flip animation, Got It / Review Again spaced repetition, mastery bar, and +15 bonus XP on completion.
Implemented QuizSessionScreen integrating FeedbackBanner, timed mode countdown, and AppState attempt submission.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [b9ff315] - 2026-12-31 12:28:31 IST

- **Progression**: `f98fa17` --> `846ecd5` --> `b9ff315`
- **Old Commit Hash**: `f98fa17` (changelog commit: `846ecd5`)
- **New Commit Hash**: `b9ff315`
- **Timestamp (IST)**: `2026-12-31 12:28:31 IST`
- **Commit Message**: `feat(ui): build theme-adaptive FeedbackBanner widget`

### Progression Summary
Implemented FeedbackBanner widget using HeritageFeedbackColors and ColorScheme for parchment light and charcoal dark themes.
Displays color-coded Correct, Incorrect, and Timed Out headers, correct-answer reveals, and educational explanations.
Verified static analysis passes with zero issues.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [f98fa17] - 2026-12-31 12:27:54 IST

- **Progression**: `d7451b7` --> `4590336` --> `f98fa17`
- **Old Commit Hash**: `d7451b7` (changelog commit: `4590336`)
- **New Commit Hash**: `f98fa17`
- **Timestamp (IST)**: `2026-12-31 12:27:54 IST`
- **Commit Message**: `feat(state): add era filters, studied toggle, and +15 flashcard XP bonus`

### Progression Summary
Extended AppState with era filter buckets, onlyStudied filtering, and _matchesEraFilter matching.
Added awardFlashcardsBonusXp (+15 XP) recording studied topics and daily activity.
Verified static analysis passes with zero issues.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [d7451b7] - 2026-12-31 12:22:40 IST

- **Progression**: `91e5902` --> `c4b8bdb` --> `d7451b7`
- **Old Commit Hash**: `91e5902` (changelog commit: `c4b8bdb`)
- **New Commit Hash**: `d7451b7`
- **Timestamp (IST)**: `2026-12-31 12:22:40 IST`
- **Commit Message**: `test(ui): test DailySpotlightCard, TopicCard, and 5-tab HomeShell`

### Progression Summary
Added fieldbook_widgets_test.dart and home_shell_test.dart verifying spotlight/topic cards, 5-tab NavigationBar, IndexedStack state preservation, and header pills.
Updated widget_test.dart for hydrated MindoraApp shell and verified all 36 tests pass.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [91e5902] - 2026-12-31 12:22:39 IST

- **Progression**: `d9988b5` --> `30bd308` --> `91e5902`
- **Old Commit Hash**: `d9988b5` (changelog commit: `30bd308`)
- **New Commit Hash**: `91e5902`
- **Timestamp (IST)**: `2026-12-31 12:22:39 IST`
- **Commit Message**: `feat(ui): build 5-tab HomeShell with IndexedStack and header pills`

### Progression Summary
Built HomeShell with a 5-destination Material 3 NavigationBar (Explore, Quiz, Scores, Progress, Saved) preserving tab state via IndexedStack.
Added header streak, theme, and profile pills with profile/PIN/guest switcher sheet.
Built ExploreTab and SavedTab wired to AppState, DailySpotlightCard, TopicCard, and reader/flashcard dialogs.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [d9988b5] - 2026-12-31 12:21:00 IST

- **Progression**: `e8ceb3e` --> `2fe42b0` --> `d9988b5`
- **Old Commit Hash**: `e8ceb3e` (changelog commit: `2fe42b0`)
- **New Commit Hash**: `d9988b5`
- **Timestamp (IST)**: `2026-12-31 12:21:00 IST`
- **Commit Message**: `feat(ui): build archival DailySpotlightCard and TopicCard widgets`

### Progression Summary
Created shared archival badge and balanced Read/Flashcards action-bar helpers in fieldbook_badges.dart.
Implemented DailySpotlightCard with antique-gold accent header, region/era badges, studied checkmark, one-tap bookmark, and preview excerpt.
Implemented TopicCard in an archival fieldbook layout with one-tap bookmarking, studied status, and balanced actions.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [e8ceb3e] - 2026-12-31 12:19:39 IST

- **Progression**: `a9a1d63` --> `282c810` --> `e8ceb3e`
- **Old Commit Hash**: `a9a1d63` (changelog commit: `282c810`)
- **New Commit Hash**: `e8ceb3e`
- **Timestamp (IST)**: `2026-12-31 12:19:39 IST`
- **Commit Message**: `test(state): add unit tests for AppState auth, filtering, mastery, and leaderboard`

### Progression Summary
Added app_state_test.dart testing PIN/guest sign-in, state rehydration, live nested-fact filtering, category mastery, improvement deltas, streak shields, and leaderboard sorting.
Confirmed all 4 test groups pass.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [a9a1d63] - 2026-12-31 12:19:38 IST

- **Progression**: `9a47547` --> `42ca464` --> `a9a1d63`
- **Old Commit Hash**: `9a47547` (changelog commit: `42ca464`)
- **New Commit Hash**: `a9a1d63`
- **Timestamp (IST)**: `2026-12-31 12:19:38 IST`
- **Commit Message**: `feat(state): add category mastery, deltas, streak shields, and leaderboard`

### Progression Summary
Added BenchmarkScholarsData with 5 curated offline benchmark scholars and LeaderboardSort options (xp, accuracy, quizzes).
Extended AppState with per-category mastery percentages, latest attempt improvement deltas, and streak shield management.
Built live combined leaderboard sorting across benchmark scholars and persisted learner profiles.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [9a47547] - 2026-12-31 12:14:31 IST

- **Progression**: `bb28a68` --> `65c7584` --> `9a47547`
- **Old Commit Hash**: `bb28a68` (changelog commit: `65c7584`)
- **New Commit Hash**: `9a47547`
- **Timestamp (IST)**: `2026-12-31 12:14:31 IST`
- **Commit Message**: `feat(state): implement AppState ChangeNotifier for hydration, auth, and live filtering`

### Progression Summary
Implemented AppState ChangeNotifier hydrating profiles, theme mode, timer seconds, bookmarks, studied topics, notes, quiz attempts, mistakes, XP, and streaks.
Added PIN-protected sign-in, profile creation, and guest mode sign-in.
Added live topic and nested LearningFact search/category filtering.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [bb28a68] - 2026-12-31 12:07:23 IST

- **Progression**: `04ca733` --> `e441971` --> `bb28a68`
- **Old Commit Hash**: `04ca733` (changelog commit: `e441971`)
- **New Commit Hash**: `bb28a68`
- **Timestamp (IST)**: `2026-12-31 12:07:23 IST`
- **Commit Message**: `test(services): add unit tests for ProgressStorageService persistence`

### Progression Summary
Added progress_storage_service_test.dart verifying profile, active user, bookmark, studied topic, note, quiz attempt, mistake, XP, streak, theme, and timer persistence.
Verified all 29 repository tests pass and pushed to origin/main.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [04ca733] - 2026-12-31 12:07:22 IST

- **Progression**: `b372b20` --> `ccceaca` --> `04ca733`
- **Old Commit Hash**: `b372b20` (changelog commit: `ccceaca`)
- **New Commit Hash**: `04ca733`
- **Timestamp (IST)**: `2026-12-31 12:07:22 IST`
- **Commit Message**: `feat(services): implement ProgressStorageService using SharedPreferences`

### Progression Summary
Implemented ProgressStorageService backed by SharedPreferences for profiles, active user ID, bookmarks, studied topics, and personal notes.
Added persistence for quiz attempts, mistake bank records, XP, learning streaks, theme mode, and timer seconds.
Added applyQuizResult helper to synchronize attempt, mistake, XP, streak, and profile state atomically.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [b372b20] - 2026-12-31 12:06:37 IST

- **Progression**: `495f674` --> `d2a8550` --> `b372b20`
- **Old Commit Hash**: `495f674` (changelog commit: `d2a8550`)
- **New Commit Hash**: `b372b20`
- **Timestamp (IST)**: `2026-12-31 12:06:37 IST`
- **Commit Message**: `test(services): add unit tests for QuizEngine scoring, streaks, and formatting`

### Progression Summary
Added quiz_engine_test.dart verifying question filtering, weighted score multipliers, answer streaks, XP rewards, and duration formatting.
Confirmed all 3 test cases pass.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [495f674] - 2026-12-31 12:06:36 IST

- **Progression**: `1367e21` --> `8486797` --> `495f674`
- **Old Commit Hash**: `1367e21` (changelog commit: `8486797`)
- **New Commit Hash**: `495f674`
- **Timestamp (IST)**: `2026-12-31 12:06:36 IST`
- **Commit Message**: `feat(services): implement QuizEngine filtering, scoring, streaks, and XP`

### Progression Summary
Implemented QuizEngine to filter question pools by category, topic, difficulty, type, and mistake bank IDs.
Added weighted question scoring, consecutive answer streak tracking, XP reward computation, and MM:SS/HH:MM:SS duration formatting.
Added full session evaluation producing QuizSessionResult.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [1367e21] - 2026-12-31 12:03:32 IST

- **Progression**: `c479d80` --> `e4a020a` --> `1367e21`
- **Old Commit Hash**: `c479d80` (changelog commit: `e4a020a`)
- **New Commit Hash**: `1367e21`
- **Timestamp (IST)**: `2026-12-31 12:03:32 IST`
- **Commit Message**: `test(data): verify 80+ quiz questions across categories, types, and difficulties`

### Progression Summary
Added quiz_questions_data_test.dart validating >=80 unique questions across all heritage categories.
Verified easy/medium/hard coverage, MCQ and true/false formats, valid option indices, and non-empty explanations.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [c479d80] - 2026-12-31 12:03:32 IST

- **Progression**: `35b995e` --> `8dc732b` --> `c479d80`
- **Old Commit Hash**: `35b995e` (changelog commit: `8dc732b`)
- **New Commit Hash**: `c479d80`
- **Timestamp (IST)**: `2026-12-31 12:03:32 IST`
- **Commit Message**: `feat(data): populate quiz_questions_data with 84 offline heritage questions`

### Progression Summary
Populated quiz_questions_data.dart with 84 offline multiple-choice and true/false heritage questions across all 7 categories and 3 difficulties.
Paired every question with an educational explanation and historical context.
Added category and difficulty filter helpers.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [35b995e] - 2026-12-31 12:01:27 IST

- **Progression**: `ba21231` --> `0a4c05c` --> `35b995e`
- **Old Commit Hash**: `ba21231` (changelog commit: `0a4c05c`)
- **New Commit Hash**: `35b995e`
- **Timestamp (IST)**: `2026-12-31 12:01:27 IST`
- **Commit Message**: `test(data): verify heritage dataset counts, uniqueness, and field integrity`

### Progression Summary
Added heritage_data_test.dart verifying >=6 categories, >=40 topics, and >=80 facts.
Asserted unique IDs, parent-child ID alignment, non-empty examples/context, and search lookup.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [ba21231] - 2026-12-31 12:01:26 IST

- **Progression**: `5d1296e` --> `3935f6a` --> `ba21231`
- **Old Commit Hash**: `5d1296e` (changelog commit: `3935f6a`)
- **New Commit Hash**: `ba21231`
- **Timestamp (IST)**: `2026-12-31 12:01:26 IST`
- **Commit Message**: `feat(data): populate heritage_topic_data with 7 categories, 42 topics, and 84 facts`

### Progression Summary
Populated heritage_topic_data.dart and category data modules with 7 cultural heritage categories, 42 curated topics, and 84 structured learning facts.
Every fact pairs clear factText with real-world examples and historical context.
Added lookup and keyword search helpers.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [5d1296e] - 2026-12-31 11:57:45 IST

- **Progression**: `252c2f8` --> `f337ea4` --> `5d1296e`
- **Old Commit Hash**: `252c2f8` (changelog commit: `f337ea4`)
- **New Commit Hash**: `5d1296e`
- **Timestamp (IST)**: `2026-12-31 11:57:45 IST`
- **Commit Message**: `test(models): add unit tests for avatars, streaks, profiles, and scoreboard`

### Progression Summary
Added profile_models_test.dart covering 10 unique HeritageAvatars, streak shield recovery, 4-digit PIN validation, guest mode, HeritageBadge, and ScoreboardEntry.
Verified flutter analyze and all profile model tests pass.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [252c2f8] - 2026-12-31 11:56:21 IST

- **Progression**: `235e123` --> `7cd6bf8` --> `252c2f8`
- **Old Commit Hash**: `235e123` (changelog commit: `7cd6bf8`)
- **New Commit Hash**: `252c2f8`
- **Timestamp (IST)**: `2026-12-31 11:56:21 IST`
- **Commit Message**: `feat(models): add LearnerProfile and ScoreboardEntry with PIN and guest mode`

### Progression Summary
Created LearnerProfile with 4-digit PIN hashing/verification, avatar binding, streak shields, and guest mode factory.
Created ScoreboardEntry for local leaderboard scores, accuracy, completed quizzes, and streak days.
Exported profile models via profile_models.dart.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [235e123] - 2026-12-31 11:53:55 IST

- **Progression**: `c152a0a` --> `6b1e8af` --> `235e123`
- **Old Commit Hash**: `c152a0a` (changelog commit: `6b1e8af`)
- **New Commit Hash**: `235e123`
- **Timestamp (IST)**: `2026-12-31 11:53:55 IST`
- **Commit Message**: `feat(models): add HeritageAvatar catalog, HeritageBadge, and LearningStreak models`

### Progression Summary
Created HeritageAvatar and HeritageAvatars catalog with 10 curated classical heritage avatars.
Implemented HeritageBadge with tiered recognition (bronze, silver, gold, laurel) and JSON serialization.
Implemented LearningStreak with consecutive-day tracking and streak shield protection.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [c152a0a] - 2026-12-31 11:53:04 IST

- **Progression**: `561a4f1` --> `fdf8cc5` --> `c152a0a`
- **Old Commit Hash**: `561a4f1` (changelog commit: `fdf8cc5`)
- **New Commit Hash**: `c152a0a`
- **Timestamp (IST)**: `2026-12-31 11:53:04 IST`
- **Commit Message**: `test(models): add unit tests for quiz difficulties, modes, and mistake tracking`

### Progression Summary
Added quiz_models_test.dart verifying easy/medium/hard difficulties and multipleChoice/trueFalse formats.
Tested QuizAttempt accuracy/mistake getters across practice, timed, and mistakeReview modes.
Verified MistakenQuestionRecord repeat-mistake and resolution JSON serialization.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [561a4f1] - 2026-12-31 11:51:46 IST

- **Progression**: `ba7be8a` --> `b695610` --> `561a4f1`
- **Old Commit Hash**: `ba7be8a` (changelog commit: `b695610`)
- **New Commit Hash**: `561a4f1`
- **Timestamp (IST)**: `2026-12-31 11:51:46 IST`
- **Commit Message**: `feat(models): add QuizQuestion, QuizAttempt, and MistakenQuestionRecord models`

### Progression Summary
Created QuizQuestion supporting easy/medium/hard difficulties and multipleChoice/trueFalse types.
Created QuizAttempt and MistakenQuestionRecord supporting practice, timed, and mistakeReview modes with per-question tracking.
Added full JSON serialization and exported via quiz_models.dart.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [ba7be8a] - 2026-12-31 11:42:02 IST

- **Progression**: `759056a` --> `07325b3` --> `ba7be8a`
- **Old Commit Hash**: `759056a` (changelog commit: `07325b3`)
- **New Commit Hash**: `ba7be8a`
- **Timestamp (IST)**: `2026-12-31 11:42:02 IST`
- **Commit Message**: `test(models): add JSON serialization unit tests for heritage models`

### Progression Summary
Added heritage_models_test.dart verifying JSON round-trips for LearningFact, HeritageTopic, and HeritageCategory.
Verified safe fallback behavior when optional JSON keys are omitted.
Confirmed flutter analyze and unit tests pass cleanly.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [759056a] - 2026-12-31 11:37:35 IST

- **Progression**: `7760ea3` --> `57ca154` --> `759056a`
- **Old Commit Hash**: `7760ea3` (changelog commit: `57ca154`)
- **New Commit Hash**: `759056a`
- **Timestamp (IST)**: `2026-12-31 11:37:35 IST`
- **Commit Message**: `feat(models): add HeritageCategory, HeritageTopic, and LearningFact models`

### Progression Summary
Created LearningFact, HeritageTopic, and HeritageCategory models with id, title, region, era, summary, tags, factText, example, and historicalContext.
Added JSON serialization (toJson/fromJson), copyWith, and value equality across all heritage models.
Exported models via heritage_models.dart and verified flutter analyze passes.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [7760ea3] - 2026-12-31 11:35:14 IST

- **Progression**: `77537d1` --> `234dd0e` --> `7760ea3`
- **Old Commit Hash**: `77537d1` (changelog commit: `234dd0e`)
- **New Commit Hash**: `7760ea3`
- **Timestamp (IST)**: `2026-12-31 11:35:14 IST`
- **Commit Message**: `test(ui): integrate MindoraLogo lockups and add theme and logo tests`

### Progression Summary
Integrated MindoraLogo compactHeader and loginHero lockups with HeritageFeedbackColors badges in MindoraHomeShell.
Added mindora_theme_test.dart and mindora_logo_test.dart covering parchment/charcoal palettes, copyWith/lerp, and light/dark lockups.
Verified flutter analyze (0 issues) and flutter test (7/7 passed), then pushed to origin/main.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [77537d1] - 2026-12-31 11:32:40 IST

- **Progression**: `13686c4` --> `0e8af63` --> `77537d1`
- **Old Commit Hash**: `13686c4` (changelog commit: `0e8af63`)
- **New Commit Hash**: `77537d1`
- **Timestamp (IST)**: `2026-12-31 11:32:40 IST`
- **Commit Message**: `feat(ui): add MindoraLogo compact header and vertical login hero lockups`

### Progression Summary
Implemented MindoraLogo widget supporting crest, compactHeader, and loginHero variants.
Built compact horizontal AppBar lockup and centered vertical login hero lockup with antique-gold ornament divider.
Verified light/dark theme adaptation and static analysis pass with zero issues.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [13686c4] - 2026-12-31 11:31:51 IST

- **Progression**: `5f7431e` --> `e15800b` --> `13686c4`
- **Old Commit Hash**: `5f7431e` (changelog commit: `e15800b`)
- **New Commit Hash**: `13686c4`
- **Timestamp (IST)**: `2026-12-31 11:31:51 IST`
- **Commit Message**: `feat(ui): build custom-painted classical heritage arch crest widget`

### Progression Summary
Created HeritageArchCrest widget backed by a CustomPainter rendering a classical heritage arch, keystone, pilaster capitals, M-vault, and clarity star.
Adapted crest strokes, niche gradient, and antique-gold accents automatically to light and dark ColorScheme and HeritageFeedbackColors.
Verified static analysis passes with zero issues.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [5f7431e] - 2026-12-31 11:30:10 IST

- **Progression**: `70e5749` --> `f8e1f2d` --> `5f7431e`
- **Old Commit Hash**: `70e5749` (changelog commit: `f8e1f2d`)
- **New Commit Hash**: `5f7431e`
- **Timestamp (IST)**: `2026-12-31 11:30:10 IST`
- **Commit Message**: `feat(theme): implement Material 3 parchment light and charcoal dark MindoraTheme`

### Progression Summary
Implemented MindoraTheme with Material 3 light (parchment) and dark (charcoal) color schemes using terracotta, deep slate, and antique gold.
Attached HeritageFeedbackColors ThemeExtension and unified component styling across cards, inputs, buttons, and navigation.
Switched MindoraApp to MindoraTheme and verified analyze and tests pass.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [70e5749] - 2026-12-31 11:27:32 IST

- **Progression**: `116d0d7` --> `b84bb50` --> `70e5749`
- **Old Commit Hash**: `116d0d7` (changelog commit: `b84bb50`)
- **New Commit Hash**: `70e5749`
- **Timestamp (IST)**: `2026-12-31 11:27:32 IST`
- **Commit Message**: `feat(theme): add HeritageFeedbackColors theme extension and heritage palette`

### Progression Summary
Defined MindoraColors tokens for parchment light surfaces, charcoal dark surfaces, terracotta, deep slate, and antique gold.
Implemented HeritageFeedbackColors ThemeExtension with light/dark variants, copyWith, lerp, and context accessor.
Verified static analysis passes with zero issues.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [116d0d7] - 2026-12-31 11:25:03 IST

- **Progression**: `e9fedd5` --> `297b309` --> `116d0d7`
- **Old Commit Hash**: `e9fedd5` (changelog commit: `297b309`)
- **New Commit Hash**: `116d0d7`
- **Timestamp (IST)**: `2026-12-31 11:25:03 IST`
- **Commit Message**: `chore(git): integrate initial mindora1 remote commit`

### Progression Summary
Merged unrelated initial remote commit (b7a2d09) from origin/main while preserving local template and Mindora project files.
Enabled fast-forward push to origin/main without rewriting history.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [e9fedd5] - 2026-12-31 11:08:21 IST

- **Progression**: `7b6ca6c` --> `1c5cd33` --> `e9fedd5`
- **Old Commit Hash**: `7b6ca6c` (changelog commit: `1c5cd33`)
- **New Commit Hash**: `e9fedd5`
- **Timestamp (IST)**: `2026-12-31 11:08:21 IST`
- **Commit Message**: `feat(web): configure mindora web manifest branding and pwa icons`

### Progression Summary
Updated web/manifest.json with Mindora name, theme_color (#0D9488), background_color (#0F172A), and categories.
Updated web/index.html metadata, theme-color, application-name, and title for Mindora PWA branding.
Replaced web/favicon.png and web/icons PNG assets with custom Mindora regular and maskable icons.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [7b6ca6c] - 2026-12-31 11:07:56 IST

- **Progression**: `9df7774` --> `4dfd743` --> `7b6ca6c`
- **Old Commit Hash**: `9df7774` (changelog commit: `4dfd743`)
- **New Commit Hash**: `7b6ca6c`
- **Timestamp (IST)**: `2026-12-31 11:07:56 IST`
- **Commit Message**: `feat(branding): add custom mindora android adaptive launcher icons`

### Progression Summary
Generated custom Mindora branding assets including adaptive foreground, background, and monochrome layers.
Configured flutter_launcher_icons (^0.14.3) in pubspec.yaml and generated mipmap-anydpi-v26 and density mipmaps.
Updated AndroidManifest.xml application label to Mindora.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__11-00-34.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [9df7774] - 2026-12-31 11:00:02 IST

- **Progression**: `9a00650` --> `64f2227` --> `9df7774`
- **Old Commit Hash**: `9a00650` (changelog commit: `64f2227`)
- **New Commit Hash**: `9df7774`
- **Timestamp (IST)**: `2026-12-31 11:00:02 IST`
- **Commit Message**: `chore(config): configure shared_preferences, flutter_lints, and mindora shell`

### Progression Summary
Added shared_preferences (^2.5.6) and tightened flutter_lints rules in analysis_options.yaml.
Implemented PreferencesService for theme mode and onboarding persistence.
Created AppTheme, MindoraApp shell, and widget test verifying persistence.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__10-36-43.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [9a00650] - 2026-12-31 10:56:38 IST

- **Progression**: `a95a8d8` --> `9a00650`
- **Old Commit Hash**: `a95a8d8`
- **New Commit Hash**: `9a00650`
- **Timestamp (IST)**: `2026-12-31 10:56:38 IST`
- **Commit Message**: `chore(scaffold): initialize mindora flutter project for android and web`

### Progression Summary
Scaffolded a fresh Flutter project named mindora in Source-Code with Android and Web targets.
Replaced the template rainwater_calculator files with com.mindora.mindora Android and Web setup.
Verified initial static analysis and widget smoke test pass cleanly.

### Keylogger Report
Log file exists at setup/keylogger/Windows/logs/2026-12-31__10-36-43.log.
Keylogger log contents were not accessed per repository workflow rules.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
