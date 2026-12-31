import 'package:material_ui/material_ui.dart';

import 'services/preferences_service.dart';
import 'theme/mindora_theme.dart';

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

/// Initial Mindora landing shell verifying theme and local preferences setup.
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

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mindora'),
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
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: colors.primaryContainer,
                      child: Icon(
                        Icons.spa_outlined,
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Welcome to Mindora',
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Mindful clarity, focus, and daily reflection — configured for Android and Web.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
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
