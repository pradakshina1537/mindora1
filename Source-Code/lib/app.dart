import 'package:material_ui/material_ui.dart';

import 'services/preferences_service.dart';
import 'theme/mindora_theme.dart';
import 'widgets/mindora_logo.dart';

/// Root widget for the Mindora application.
class MindoraApp extends StatefulWidget {
  const MindoraApp({super.key, this.preferencesService});

  final PreferencesService? preferencesService;

  @override
  State<MindoraApp> createState() => _MindoraAppState();
}

class _MindoraAppState extends State<MindoraApp> {
  late ThemeMode _themeMode;

  @override
  void initState() {
    super.initState();
    _themeMode = _parseThemeMode(widget.preferencesService?.themeModeName);
  }

  ThemeMode _parseThemeMode(String? name) {
    return switch (name) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> _cycleThemeMode() async {
    final nextMode = switch (_themeMode) {
      ThemeMode.system => ThemeMode.light,
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.system,
    };
    setState(() => _themeMode = nextMode);
    await widget.preferencesService?.setThemeModeName(nextMode.name);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mindora',
      debugShowCheckedModeBanner: false,
      theme: MindoraTheme.light,
      darkTheme: MindoraTheme.dark,
      themeMode: _themeMode,
      home: MindoraHomeShell(
        themeMode: _themeMode,
        onCycleTheme: _cycleThemeMode,
      ),
    );
  }
}

/// Initial Mindora landing shell showcasing MindoraTheme and MindoraLogo.
class MindoraHomeShell extends StatelessWidget {
  const MindoraHomeShell({
    super.key,
    required this.themeMode,
    required this.onCycleTheme,
  });

  final ThemeMode themeMode;
  final VoidCallback onCycleTheme;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final feedback = HeritageFeedbackColors.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const MindoraLogo.compactHeader(),
        actions: [
          IconButton(
            tooltip: 'Switch theme (${themeMode.name})',
            onPressed: onCycleTheme,
            icon: Icon(
              switch (themeMode) {
                ThemeMode.light => Icons.light_mode_outlined,
                ThemeMode.dark => Icons.dark_mode_outlined,
                ThemeMode.system => Icons.brightness_auto_outlined,
              },
            ),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 32,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const MindoraLogo.loginHero(),
                    const SizedBox(height: 24),
                    Text(
                      'Welcome to Mindora',
                      textAlign: TextAlign.center,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Mindful clarity, focus, and daily reflection — styled with parchment light & charcoal dark heritage themes.',
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      alignment: WrapAlignment.center,
                      children: [
                        _HeritageBadge(
                          label: 'Clarity',
                          background: feedback.successContainer,
                          foreground: feedback.success,
                        ),
                        _HeritageBadge(
                          label: 'Focus',
                          background: feedback.infoContainer,
                          foreground: feedback.info,
                        ),
                        _HeritageBadge(
                          label: 'Heritage',
                          background: feedback.warningContainer,
                          foreground: feedback.warning,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeritageBadge extends StatelessWidget {
  const _HeritageBadge({
    required this.label,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: foreground,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
