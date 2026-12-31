import 'package:material_ui/material_ui.dart';

import '../models/profile_models.dart';
import '../providers/app_state.dart';
import '../theme/mindora_theme.dart';
import '../widgets/mindora_logo.dart';
import 'explore_screen.dart';
import 'progress_screen.dart';
import 'quiz_setup_screen.dart';
import 'saved_settings_screen.dart';
import 'scoreboard_screen.dart';

/// Main 5-destination Material 3 application shell preserving tab state via [IndexedStack].
class HomeShell extends StatefulWidget {
  const HomeShell({
    super.key,
    required this.appState,
    this.initialIndex = 0,
  });

  final AppState appState;
  final int initialIndex;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex.clamp(0, 4);
  }

  @override
  Widget build(BuildContext context) {
    final appState = widget.appState;
    final profile = appState.activeProfile;
    final colors = Theme.of(context).colorScheme;
    final feedback = HeritageFeedbackColors.of(context);

    final themeLabel = switch (appState.themeMode) {
      ThemeMode.light => 'Light',
      ThemeMode.dark => 'Dark',
      ThemeMode.system => 'Auto',
    };
    final themeIcon = switch (appState.themeMode) {
      ThemeMode.light => Icons.light_mode_outlined,
      ThemeMode.dark => Icons.dark_mode_outlined,
      ThemeMode.system => Icons.brightness_auto_outlined,
    };

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: const MindoraLogo.compactHeader(),
        actions: [
          Flexible(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(right: 12),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _HeaderPill(
                    key: const Key('header_streak_pill'),
                    icon: Icons.local_fire_department_outlined,
                    label: '${appState.streak.currentDays}d',
                    trailingIcon: appState.hasStreakShield
                        ? Icons.shield_outlined
                        : null,
                    backgroundColor: feedback.warningContainer,
                    foregroundColor: feedback.warning,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '${appState.streak.currentDays}-day streak • ${appState.streakShields} streak shield(s) ready',
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 6),
                  _HeaderPill(
                    key: const Key('header_theme_pill'),
                    icon: themeIcon,
                    label: themeLabel,
                    backgroundColor: colors.surfaceContainer,
                    foregroundColor: colors.onSurface,
                    onTap: appState.cycleThemeMode,
                  ),
                  const SizedBox(width: 6),
                  _HeaderPill(
                    key: const Key('header_profile_pill'),
                    icon: profile?.isGuest ?? true
                        ? Icons.person_outline
                        : Icons.verified_user_outlined,
                    label: profile?.displayName ?? 'Guest',
                    backgroundColor: colors.primaryContainer,
                    foregroundColor: colors.onPrimaryContainer,
                    onTap: () => _showProfileSheet(context, appState),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          ExploreScreen(appState: appState),
          QuizSetupScreen(appState: appState),
          ScoreboardScreen(appState: appState),
          ProgressScreen(appState: appState),
          SavedSettingsScreen(appState: appState),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            selectedIcon: Icon(Icons.quiz),
            label: 'Quiz',
          ),
          NavigationDestination(
            icon: Icon(Icons.leaderboard_outlined),
            selectedIcon: Icon(Icons.leaderboard),
            label: 'Scores',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights),
            label: 'Progress',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_outline),
            selectedIcon: Icon(Icons.bookmark),
            label: 'Saved',
          ),
        ],
      ),
    );
  }

  Future<void> _showProfileSheet(BuildContext context, AppState appState) {
    final nameController = TextEditingController();
    final pinController = TextEditingController();

    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          20,
          20,
          20 + MediaQuery.viewInsetsOf(sheetContext).bottom,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(child: MindoraLogo.loginHero(crestSize: 72)),
              const SizedBox(height: 16),
              Text(
                'Active Profile: ${appState.activeProfile?.displayName ?? 'None'}',
                style: Theme.of(sheetContext).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 10),
              if (appState.profiles.isNotEmpty) ...[
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final p in appState.profiles)
                      ActionChip(
                        avatar: Icon(
                          p.hasPinProtection ? Icons.lock_outline : Icons.person,
                          size: 16,
                        ),
                        label: Text(p.displayName),
                        onPressed: () async {
                          await appState.signInWithProfile(p.id);
                          if (sheetContext.mounted) Navigator.pop(sheetContext);
                        },
                      ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'New scholar display name',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: pinController,
                keyboardType: TextInputType.number,
                maxLength: 4,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Optional 4-digit PIN',
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () async {
                        await appState.signInAsGuest();
                        if (sheetContext.mounted) Navigator.pop(sheetContext);
                      },
                      child: const Text('Guest Mode'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton(
                      onPressed: () async {
                        final name = nameController.text.trim();
                        if (name.isEmpty) return;
                        final pin = pinController.text.trim();
                        if (pin.isNotEmpty && !LearnerProfile.isValidPin(pin)) {
                          return;
                        }
                        await appState.createProfile(
                          displayName: name,
                          pin: pin.isEmpty ? null : pin,
                        );
                        if (sheetContext.mounted) Navigator.pop(sheetContext);
                      },
                      child: const Text('Create Profile'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: TextButton.icon(
                  onPressed: () async {
                    await appState.signOut();
                    if (sheetContext.mounted) Navigator.pop(sheetContext);
                  },
                  icon: const Icon(Icons.logout),
                  label: const Text('Sign Out'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderPill extends StatelessWidget {
  const _HeaderPill({
    super.key,
    required this.icon,
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.onTap,
    this.trailingIcon,
  });

  final IconData icon;
  final String label;
  final Color backgroundColor;
  final Color foregroundColor;
  final VoidCallback onTap;
  final IconData? trailingIcon;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 15, color: foregroundColor),
              const SizedBox(width: 4),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 96),
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: foregroundColor,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
              if (trailingIcon != null) ...[
                const SizedBox(width: 4),
                Icon(trailingIcon, size: 13, color: foregroundColor),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
