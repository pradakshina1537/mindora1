import 'package:material_ui/material_ui.dart';

import '../providers/app_state.dart';
import '../screens/home_shell.dart';
import '../screens/login_screen.dart';
import '../services/preferences_service.dart';
import '../services/progress_storage_service.dart';
import '../theme/mindora_theme.dart';

/// Root widget for the Mindora application, hydrating [AppState], applying
/// [ThemeMode], and switching reactively between [LoginScreen] and [HomeShell].
class MindoraApp extends StatefulWidget {
  const MindoraApp({
    super.key,
    this.appState,
    this.preferencesService,
  });

  final AppState? appState;
  final PreferencesService? preferencesService;

  @override
  State<MindoraApp> createState() => _MindoraAppState();
}

class _MindoraAppState extends State<MindoraApp> {
  AppState? _ownedAppState;
  late ThemeMode _fallbackThemeMode;

  AppState? get _effectiveState => widget.appState ?? _ownedAppState;

  @override
  void initState() {
    super.initState();
    _fallbackThemeMode = _parseThemeMode(widget.preferencesService?.themeModeName);
    if (widget.appState == null) {
      _bootstrapFallbackState();
    }
  }

  Future<void> _bootstrapFallbackState() async {
    final storage = await ProgressStorageService.init();
    final state = AppState(storage: storage);
    await state.hydrate();
    if (!mounted) return;
    setState(() {
      _ownedAppState = state;
    });
  }

  ThemeMode _parseThemeMode(String? name) {
    return switch (name) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  @override
  Widget build(BuildContext context) {
    final state = _effectiveState;
    if (state == null) {
      return MaterialApp(
        title: 'Mindora',
        debugShowCheckedModeBanner: false,
        theme: MindoraTheme.light,
        darkTheme: MindoraTheme.dark,
        themeMode: _fallbackThemeMode,
        home: const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        return MaterialApp(
          title: 'Mindora',
          debugShowCheckedModeBanner: false,
          theme: MindoraTheme.light,
          darkTheme: MindoraTheme.dark,
          themeMode: state.themeMode,
          home: AnimatedSwitcher(
            duration: const Duration(milliseconds: 240),
            child: state.isSignedIn
                ? HomeShell(
                    key: ValueKey('home-${state.activeProfile?.id}'),
                    appState: state,
                  )
                : LoginScreen(
                    key: const ValueKey('login'),
                    appState: state,
                  ),
          ),
        );
      },
    );
  }
}
