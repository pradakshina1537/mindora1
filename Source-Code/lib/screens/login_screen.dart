import 'package:material_ui/material_ui.dart';

import '../models/profile_models.dart';
import '../providers/app_state.dart';
import '../theme/mindora_theme.dart';
import '../widgets/mindora_logo.dart';

/// Authentication & onboarding screen featuring [MindoraLogo.loginHero],
/// saved scholar profile sign-in with optional 4-digit PIN verification,
/// 10-avatar scholar creation, and instant Guest mode.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.appState});

  final AppState appState;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _pinController = TextEditingController();
  String _selectedAvatarId = HeritageAvatars.all.first.id;
  String? _formError;

  @override
  void dispose() {
    _nameController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  Future<void> _handleProfileTap(LearnerProfile profile) async {
    if (!profile.hasPinProtection) {
      await widget.appState.signInWithProfile(profile.id);
      return;
    }

    final pinInput = TextEditingController();
    String? dialogError;
    if (!mounted) return;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text('Unlock ${profile.displayName}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: pinInput,
                keyboardType: TextInputType.number,
                maxLength: 4,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: '4-digit PIN',
                  errorText: dialogError,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                final ok = await widget.appState.signInWithProfile(
                  profile.id,
                  pin: pinInput.text,
                );
                if (ok) {
                  if (dialogContext.mounted) Navigator.pop(dialogContext);
                } else {
                  setDialogState(() {
                    dialogError = widget.appState.authError ?? 'Invalid PIN';
                  });
                }
              },
              child: const Text('Unlock'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleCreateProfile() async {
    final name = _nameController.text.trim();
    final pin = _pinController.text.trim();

    if (name.isEmpty) {
      setState(() => _formError = 'Please enter a scholar display name.');
      return;
    }
    if (pin.isNotEmpty && !LearnerProfile.isValidPin(pin)) {
      setState(() => _formError = 'Optional PIN must be exactly 4 digits.');
      return;
    }

    setState(() => _formError = null);
    await widget.appState.createProfile(
      displayName: name,
      avatarId: _selectedAvatarId,
      pin: pin.isEmpty ? null : pin,
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = widget.appState;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final feedback = HeritageFeedbackColors.of(context);

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            tooltip: 'Switch theme (${appState.themeMode.name})',
            onPressed: appState.cycleThemeMode,
            icon: Icon(
              switch (appState.themeMode) {
                ThemeMode.light => Icons.light_mode_outlined,
                ThemeMode.dark => Icons.dark_mode_outlined,
                ThemeMode.system => Icons.brightness_auto_outlined,
              },
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 540),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Center(child: MindoraLogo.loginHero()),
                  const SizedBox(height: 24),
                  if (appState.profiles.isNotEmpty) ...[
                    Text(
                      'Saved Scholar Profiles',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 10),
                    for (final profile in appState.profiles) ...[
                      Card(
                        color: colors.surfaceContainerLowest,
                        child: ListTile(
                          onTap: () => _handleProfileTap(profile),
                          leading: CircleAvatar(
                            backgroundColor:
                                Color(profile.avatar.accentHex).withValues(alpha: 0.16),
                            child: Icon(
                              profile.isGuest
                                  ? Icons.explore_outlined
                                  : Icons.person_outline,
                              color: Color(profile.avatar.accentHex),
                            ),
                          ),
                          title: Text(
                            profile.displayName,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Text(
                            '${profile.avatar.name} • ${profile.totalXp} XP',
                          ),
                          trailing: Icon(
                            profile.hasPinProtection
                                ? Icons.lock_outline
                                : Icons.arrow_forward_ios,
                            size: 18,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                    const SizedBox(height: 12),
                  ],
                  Card(
                    color: colors.surfaceContainerLowest,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Begin a New Scholar Journal',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            key: const Key('login_name_field'),
                            controller: _nameController,
                            decoration: const InputDecoration(
                              labelText: 'Scholar display name',
                              prefixIcon: Icon(Icons.badge_outlined),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Choose Heritage Avatar',
                            style: theme.textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final avatar in HeritageAvatars.all)
                                ChoiceChip(
                                  label: Text(avatar.name),
                                  selected: _selectedAvatarId == avatar.id,
                                  onSelected: (_) => setState(
                                    () => _selectedAvatarId = avatar.id,
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            key: const Key('login_pin_field'),
                            controller: _pinController,
                            keyboardType: TextInputType.number,
                            maxLength: 4,
                            obscureText: true,
                            decoration: const InputDecoration(
                              labelText: 'Optional 4-digit PIN',
                              prefixIcon: Icon(Icons.lock_outline),
                            ),
                          ),
                          if (_formError != null) ...[
                            const SizedBox(height: 6),
                            Text(
                              _formError!,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: feedback.danger,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                          const SizedBox(height: 10),
                          FilledButton.icon(
                            key: const Key('login_create_button'),
                            onPressed: _handleCreateProfile,
                            icon: const Icon(Icons.auto_stories_outlined),
                            label: const Text('Create Scholar Profile'),
                          ),
                          const SizedBox(height: 10),
                          OutlinedButton.icon(
                            key: const Key('login_guest_button'),
                            onPressed: () => appState.signInAsGuest(),
                            icon: const Icon(Icons.explore_outlined),
                            label: const Text('Continue as Guest'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
