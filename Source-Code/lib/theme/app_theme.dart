import 'package:material_ui/material_ui.dart';

/// Mindora Material 3 light and dark theme definitions.
abstract final class AppTheme {
  static const Color brandPrimary = Color(0xFF0D9488);
  static const Color brandDeep = Color(0xFF0F172A);
  static const Color brandAccent = Color(0xFF6366F1);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: brandPrimary,
          secondary: brandAccent,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF6FAF9),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: brandPrimary,
          secondary: brandAccent,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: brandDeep,
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      );
}
