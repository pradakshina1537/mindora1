import 'package:material_ui/material_ui.dart';

import 'heritage_feedback_colors.dart';

export 'heritage_feedback_colors.dart';

/// Material 3 light and dark theme definitions for Mindora.
abstract final class MindoraTheme {
  static final ColorScheme _lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: MindoraColors.terracotta,
    onPrimary: MindoraColors.parchmentSurface,
    primaryContainer: const Color(0xFFF3DDD4),
    onPrimaryContainer: const Color(0xFF4A1B0C),
    secondary: MindoraColors.deepSlate,
    onSecondary: MindoraColors.parchmentSurface,
    secondaryContainer: const Color(0xFFD9E1EA),
    onSecondaryContainer: const Color(0xFF13202E),
    tertiary: MindoraColors.antiqueGold,
    onTertiary: const Color(0xFF241A05),
    tertiaryContainer: const Color(0xFFF4E8C6),
    onTertiaryContainer: const Color(0xFF362705),
    error: HeritageFeedbackColors.light.danger,
    onError: HeritageFeedbackColors.light.onDanger,
    errorContainer: HeritageFeedbackColors.light.dangerContainer,
    onErrorContainer: const Color(0xFF48100C),
    surface: MindoraColors.parchment,
    onSurface: MindoraColors.parchmentInk,
    surfaceContainerLowest: MindoraColors.parchmentSurface,
    surfaceContainerLow: const Color(0xFFF8F4EA),
    surfaceContainer: MindoraColors.parchmentContainer,
    surfaceContainerHigh: MindoraColors.parchmentContainerHigh,
    surfaceContainerHighest: const Color(0xFFDDD0B8),
    onSurfaceVariant: MindoraColors.parchmentMutedInk,
    outline: MindoraColors.parchmentOutline,
    outlineVariant: const Color(0xFFE4DAC8),
    shadow: const Color(0x1F1E1B18),
    scrim: const Color(0x661E1B18),
    inverseSurface: MindoraColors.charcoalSurface,
    onInverseSurface: MindoraColors.charcoalInk,
    inversePrimary: MindoraColors.terracottaLight,
  );

  static final ColorScheme _darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: MindoraColors.terracottaLight,
    onPrimary: const Color(0xFF391408),
    primaryContainer: const Color(0xFF5D2715),
    onPrimaryContainer: const Color(0xFFF9DDD2),
    secondary: MindoraColors.deepSlateLight,
    onSecondary: const Color(0xFF111E2B),
    secondaryContainer: MindoraColors.deepSlate,
    onSecondaryContainer: const Color(0xFFDCE6F0),
    tertiary: MindoraColors.antiqueGoldLight,
    onTertiary: const Color(0xFF2A1E04),
    tertiaryContainer: const Color(0xFF4D3B12),
    onTertiaryContainer: const Color(0xFFF7E9C3),
    error: HeritageFeedbackColors.dark.danger,
    onError: HeritageFeedbackColors.dark.onDanger,
    errorContainer: HeritageFeedbackColors.dark.dangerContainer,
    onErrorContainer: const Color(0xFFFAD8D5),
    surface: MindoraColors.charcoal,
    onSurface: MindoraColors.charcoalInk,
    surfaceContainerLowest: const Color(0xFF101113),
    surfaceContainerLow: MindoraColors.charcoalSurface,
    surfaceContainer: MindoraColors.charcoalContainer,
    surfaceContainerHigh: MindoraColors.charcoalContainerHigh,
    surfaceContainerHighest: const Color(0xFF3D4148),
    onSurfaceVariant: MindoraColors.charcoalMutedInk,
    outline: MindoraColors.charcoalOutline,
    outlineVariant: const Color(0xFF2E3137),
    shadow: const Color(0x66000000),
    scrim: const Color(0x99000000),
    inverseSurface: MindoraColors.parchmentSurface,
    onInverseSurface: MindoraColors.parchmentInk,
    inversePrimary: MindoraColors.terracotta,
  );

  /// Parchment light Material 3 theme.
  static ThemeData get light => _buildTheme(
        colorScheme: _lightColorScheme,
        feedbackColors: HeritageFeedbackColors.light,
        cardSurface: MindoraColors.parchmentSurface,
      );

  /// Charcoal dark Material 3 theme.
  static ThemeData get dark => _buildTheme(
        colorScheme: _darkColorScheme,
        feedbackColors: HeritageFeedbackColors.dark,
        cardSurface: MindoraColors.charcoalSurface,
      );

  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required HeritageFeedbackColors feedbackColors,
    required Color cardSurface,
  }) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      extensions: <ThemeExtension<dynamic>>[feedbackColors],
    );

    final borderRadius = BorderRadius.circular(18);
    final outlineSide = BorderSide(color: colorScheme.outlineVariant);

    return base.copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        color: cardSurface,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: outlineSide,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant,
        thickness: 1,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: borderRadius),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: colorScheme.outline),
          shape: RoundedRectangleBorder(borderRadius: borderRadius),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerLow,
        border: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(color: colorScheme.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(color: colorScheme.primary, width: 1.6),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: colorScheme.surfaceContainer,
        side: outlineSide,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: cardSurface,
        indicatorColor: colorScheme.primaryContainer,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
    );
  }
}
