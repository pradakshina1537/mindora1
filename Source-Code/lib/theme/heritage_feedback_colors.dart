import 'package:material_ui/material_ui.dart';

/// Core heritage color tokens for Mindora's parchment light and charcoal dark palettes.
abstract final class MindoraColors {
  // Light parchment surfaces
  static const Color parchment = Color(0xFFF7F2E7);
  static const Color parchmentSurface = Color(0xFFFDFBF6);
  static const Color parchmentContainer = Color(0xFFEDE4D3);
  static const Color parchmentContainerHigh = Color(0xFFE5DAC4);
  static const Color parchmentOutline = Color(0xFFD4C8B3);
  static const Color parchmentInk = Color(0xFF1E1B18);
  static const Color parchmentMutedInk = Color(0xFF635B50);

  // Dark charcoal surfaces
  static const Color charcoal = Color(0xFF151618);
  static const Color charcoalSurface = Color(0xFF1E2023);
  static const Color charcoalContainer = Color(0xFF272A2E);
  static const Color charcoalContainerHigh = Color(0xFF32363B);
  static const Color charcoalOutline = Color(0xFF3F434A);
  static const Color charcoalInk = Color(0xFFF2ECE1);
  static const Color charcoalMutedInk = Color(0xFFA8A095);

  // Brand heritage accents
  static const Color terracotta = Color(0xFFB85A3A);
  static const Color terracottaLight = Color(0xFFDF8263);
  static const Color deepSlate = Color(0xFF263648);
  static const Color deepSlateLight = Color(0xFF93AAC2);
  static const Color antiqueGold = Color(0xFFC29738);
  static const Color antiqueGoldLight = Color(0xFFE0B95B);
}

/// Semantic feedback palette tailored to Mindora's classical heritage aesthetic.
@immutable
class HeritageFeedbackColors extends ThemeExtension<HeritageFeedbackColors> {
  const HeritageFeedbackColors({
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.warning,
    required this.onWarning,
    required this.warningContainer,
    required this.danger,
    required this.onDanger,
    required this.dangerContainer,
    required this.info,
    required this.onInfo,
    required this.infoContainer,
    required this.goldAccent,
    required this.onGoldAccent,
  });

  final Color success;
  final Color onSuccess;
  final Color successContainer;
  final Color warning;
  final Color onWarning;
  final Color warningContainer;
  final Color danger;
  final Color onDanger;
  final Color dangerContainer;
  final Color info;
  final Color onInfo;
  final Color infoContainer;
  final Color goldAccent;
  final Color onGoldAccent;

  static const HeritageFeedbackColors light = HeritageFeedbackColors(
    success: Color(0xFF2F6F4E),
    onSuccess: Color(0xFFFBF9F4),
    successContainer: Color(0xFFDCEBE0),
    warning: Color(0xFFB4761A),
    onWarning: Color(0xFFFDFBF6),
    warningContainer: Color(0xFFF5E5C8),
    danger: Color(0xFFA83A32),
    onDanger: Color(0xFFFDFBF6),
    dangerContainer: Color(0xFFF4D9D6),
    info: Color(0xFF2B5876),
    onInfo: Color(0xFFFDFBF6),
    infoContainer: Color(0xFFD8E4EC),
    goldAccent: MindoraColors.antiqueGold,
    onGoldAccent: Color(0xFF231A06),
  );

  static const HeritageFeedbackColors dark = HeritageFeedbackColors(
    success: Color(0xFF6AB58D),
    onSuccess: Color(0xFF0E2318),
    successContainer: Color(0xFF1E3B2B),
    warning: Color(0xFFE3A84B),
    onWarning: Color(0xFF291A03),
    warningContainer: Color(0xFF3E2B10),
    danger: Color(0xFFE07068),
    onDanger: Color(0xFF2E0D0B),
    dangerContainer: Color(0xFF471C19),
    info: Color(0xFF77A9CA),
    onInfo: Color(0xFF0E202C),
    infoContainer: Color(0xFF1D3342),
    goldAccent: MindoraColors.antiqueGoldLight,
    onGoldAccent: Color(0xFF261C05),
  );

  /// Convenience accessor from [BuildContext] with safe light fallback.
  static HeritageFeedbackColors of(BuildContext context) {
    return Theme.of(context).extension<HeritageFeedbackColors>() ?? light;
  }

  @override
  HeritageFeedbackColors copyWith({
    Color? success,
    Color? onSuccess,
    Color? successContainer,
    Color? warning,
    Color? onWarning,
    Color? warningContainer,
    Color? danger,
    Color? onDanger,
    Color? dangerContainer,
    Color? info,
    Color? onInfo,
    Color? infoContainer,
    Color? goldAccent,
    Color? onGoldAccent,
  }) {
    return HeritageFeedbackColors(
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successContainer: successContainer ?? this.successContainer,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      warningContainer: warningContainer ?? this.warningContainer,
      danger: danger ?? this.danger,
      onDanger: onDanger ?? this.onDanger,
      dangerContainer: dangerContainer ?? this.dangerContainer,
      info: info ?? this.info,
      onInfo: onInfo ?? this.onInfo,
      infoContainer: infoContainer ?? this.infoContainer,
      goldAccent: goldAccent ?? this.goldAccent,
      onGoldAccent: onGoldAccent ?? this.onGoldAccent,
    );
  }

  @override
  HeritageFeedbackColors lerp(
    covariant ThemeExtension<HeritageFeedbackColors>? other,
    double t,
  ) {
    if (other is! HeritageFeedbackColors) return this;
    return HeritageFeedbackColors(
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      successContainer:
          Color.lerp(successContainer, other.successContainer, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      onWarning: Color.lerp(onWarning, other.onWarning, t)!,
      warningContainer:
          Color.lerp(warningContainer, other.warningContainer, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      onDanger: Color.lerp(onDanger, other.onDanger, t)!,
      dangerContainer: Color.lerp(dangerContainer, other.dangerContainer, t)!,
      info: Color.lerp(info, other.info, t)!,
      onInfo: Color.lerp(onInfo, other.onInfo, t)!,
      infoContainer: Color.lerp(infoContainer, other.infoContainer, t)!,
      goldAccent: Color.lerp(goldAccent, other.goldAccent, t)!,
      onGoldAccent: Color.lerp(onGoldAccent, other.onGoldAccent, t)!,
    );
  }
}
