# Mindora

> **App ID:** `245`  
> **App Name:** Mindora  
> **Package ID:** `com.mindora.mindora`  
> **Platforms:** Android & Web (Flutter Material 3)  
> **Latest Release:** `v1.0.0` — `apk/mindora-1.0.0.apk` / `apk/mindora-1.0.0.aab`  
> **Status:** Completed

---

## Description

**Mindora** is an offline-first cultural heritage learning, spaced-repetition flashcard, and adaptive quiz companion built with Flutter for Android and Web. It organizes 7 cultural heritage domains, 42 curated topics, and 84 structured learning facts (pairing clear explanations with real-world examples and historical context) into a calm archival fieldbook styled with parchment light and charcoal dark Material 3 themes. Learners can study at their own pace with personal topic notes, flip animated flashcards with spaced repetition, challenge themselves across Practice, Timed, and Mistake Review quiz modes, and track mastery trends, streaks with shield protection, heritage badges, and an offline scholar leaderboard.

---

## End Users

- **Lifelong Cultural Learners & Museum Visitors:** Explore world architecture, sacred sanctuaries, ancient scripts, maritime trade, classical arts, science, and living traditions completely offline.
- **Students & History Enthusiasts:** Practice recall with 3D-animated spaced-repetition flashcards, personal study notes, and 84 difficulty-tiered quiz questions (`Easy`, `Medium`, `Hard`).
- **Shared-Device Families & Study Groups:** Create multiple local scholar profiles with 10 heritage avatars and optional 4-digit PIN protection, or jump in immediately with Guest Mode.

---

## Technical Flow

```text
main.dart
  └─ ProgressStorageService.init() (SharedPreferences)
       └─ AppState.hydrate()
            ├─ No active profile ──▶ LoginScreen (Guest Mode / Saved Profiles + 4-digit PIN / New Profile)
            └─ Signed-in profile ──▶ HomeShell (5-tab NavigationBar + IndexedStack + Streak/Theme/Profile Header Pills)
                                       ├─ ExploreScreen ──▶ TopicDetailScreen ──▶ FlashcardsScreen (+15 Bonus XP)
                                       │                                        └─ QuizRunnerScreen
                                       ├─ QuizSetupScreen ──▶ QuizRunnerScreen (Practice / Timed / Mistake Review)
                                       │                        └─ FeedbackBanner ──▶ QuizResultScreen (Itemized XP & Retry)
                                       ├─ ScoreboardScreen (Rank Progress, Segmented Leaderboard, Badges Grid)
                                       ├─ ProgressScreen (Metric Cards, 10-Attempt ScoreTrendChart, CategoryMasteryCards)
                                       └─ SavedSettingsScreen (Bookmarks, Mistake Bank, Theme, Timer, Export, Reset, Sign Out)
```

1. **Hydration & Auth:** On launch, `ProgressStorageService` initializes `SharedPreferences`, and `AppState` hydrates themes, per-question timer limits, saved `LearnerProfile`s, and the active learner's progress (`bookmarks`, `studiedTopicIds`, `topicNotes`, `quizAttempts`, `mistakes`, `xp`, `streak`).
2. **Offline Knowledge & Quiz Engine:** `HeritageTopicData` provides 7 categories, 42 topics, and 84 facts, while `QuizQuestionsData` supplies 84 offline multiple-choice and true/false questions. `QuizEngine` filters pools by category, topic, difficulty, type, and unresolved mistake IDs, computes streak-weighted scores, formats durations, and breaks down XP rewards.
3. **Persistence & Analytics:** Every study action, personal note, flashcard completion (+15 XP), and quiz attempt updates `AppState`, persists atomically through `ProgressStorageService`, updates per-category mastery percentages and attempt improvement deltas, and protects 1-day streak gaps with streak shields.

---

## Key Features

- **Material 3 Heritage Theme:** Parchment light (`#F7F2E7`) and charcoal dark (`#151618`) palettes accented with terracotta, deep slate, antique gold, and the `HeritageFeedbackColors` `ThemeExtension`.
- **Custom Branding & `MindoraLogo`:** Custom-painted classical heritage arch crest with compact AppBar and vertical login hero lockups, Android adaptive launcher icons (`mipmap-anydpi-v26/ic_launcher.xml`), and Web PWA manifest branding.
- **Archival Fieldbook & Flashcards:** Live search across topics, facts, examples, and eras; category/era/saved/studied filters; `DailySpotlightCard`; `TopicDetailScreen` with collapsible notes; and spaced-repetition `FlashcardsScreen`.
- **Adaptive Quiz Studio & Runner:** `QuizSetupScreen` (Mixed/category, Practice/Timed/Mistake Review, Easy/Medium/Hard, 10/20/30 count or slider), `QuizRunnerScreen` (progress bar, live streak, per-question timer, fact clue toggle, `FeedbackBanner`), and `QuizResultScreen` (itemized XP, personal best, answer review, retry missed).
- **Custom-Painted Analytics & Scoreboard:** `ScoreTrendChart` (last 10 attempts), `CategoryMasteryCard` radial progress rings, offline benchmark scholar leaderboard sortable by XP/Accuracy/Quizzes, and 8 heritage badges.

---

## Project Structure

```text
.
├── Source-Code/
│   ├── lib/
│   │   ├── data/          # Heritage categories/topics/facts, quiz questions, badges, benchmark scholars
│   │   ├── models/        # Heritage, quiz, avatar, badge, streak, profile & scoreboard models
│   │   ├── providers/     # AppState (ChangeNotifier)
│   │   ├── screens/       # Login, HomeShell, Explore, TopicDetail, Flashcards, QuizSetup/Runner/Result, Scoreboard, Progress, SavedSettings
│   │   ├── services/      # QuizEngine, ProgressStorageService, PreferencesService
│   │   ├── theme/         # MindoraTheme & HeritageFeedbackColors
│   │   └── widgets/       # MindoraLogo, HeritageArchCrest, DailySpotlightCard, TopicCard, FeedbackBanner, ScoreTrendChart, CategoryMasteryCard
│   ├── android/           # Android adaptive launcher icons & manifest
│   ├── web/               # Web manifest & PWA icons
│   └── test/              # Comprehensive unit & widget test suite
├── apk/                   # Release APK & AAB build outputs
├── assets/                # Brand icon artwork
└── CHANGELOG.md           # Two-commit progression log
```

---

## Testing & Verification

| Check | Command | Result |
|---|---|---|
| Static Analysis | `flutter analyze` | PASS — 0 issues found |
| Unit & Widget Tests | `flutter test` | PASS — 46/46 tests passed across 12 test files |
| Android Release APK | `flutter build apk --release` | PASS — `apk/mindora-1.0.0.apk` (49.5 MiB / 51,932,775 bytes) |
| Android Release App Bundle | `flutter build appbundle --release` | `apk/mindora-1.0.0.aab` (49.3 MiB / 51,665,459 bytes; symbol-stripping warning reported by Flutter CLI) |
| Web Release Build | `flutter build web --release` | PASS — `Source-Code/build/web` |

---

## Changelog

Every milestone is tracked using a two-commit progression workflow in [CHANGELOG.md](CHANGELOG.md).
