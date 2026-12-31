import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mindora/theme/mindora_theme.dart';

void main() {
  group('MindoraTheme & HeritageFeedbackColors', () {
    test('light theme uses parchment surfaces and terracotta/slate/gold', () {
      final theme = MindoraTheme.light;
      expect(theme.useMaterial3, isTrue);
      expect(theme.brightness, Brightness.light);
      expect(theme.colorScheme.surface, MindoraColors.parchment);
      expect(theme.colorScheme.primary, MindoraColors.terracotta);
      expect(theme.colorScheme.secondary, MindoraColors.deepSlate);
      expect(theme.colorScheme.tertiary, MindoraColors.antiqueGold);

      final feedback = theme.extension<HeritageFeedbackColors>();
      expect(feedback, isNotNull);
      expect(feedback!.goldAccent, MindoraColors.antiqueGold);
    });

    test('dark theme uses charcoal surfaces and adapted heritage colors', () {
      final theme = MindoraTheme.dark;
      expect(theme.useMaterial3, isTrue);
      expect(theme.brightness, Brightness.dark);
      expect(theme.colorScheme.surface, MindoraColors.charcoal);
      expect(theme.colorScheme.primary, MindoraColors.terracottaLight);
      expect(theme.colorScheme.secondary, MindoraColors.deepSlateLight);
      expect(theme.colorScheme.tertiary, MindoraColors.antiqueGoldLight);

      final feedback = theme.extension<HeritageFeedbackColors>();
      expect(feedback, isNotNull);
      expect(feedback!.goldAccent, MindoraColors.antiqueGoldLight);
    });

    test('HeritageFeedbackColors supports copyWith and lerp', () {
      const custom = Color(0xFF123456);
      final copied = HeritageFeedbackColors.light.copyWith(success: custom);
      expect(copied.success, custom);
      expect(copied.danger, HeritageFeedbackColors.light.danger);

      final mid = HeritageFeedbackColors.light.lerp(
        HeritageFeedbackColors.dark,
        0.5,
      );
      expect(
        mid.goldAccent,
        Color.lerp(
          HeritageFeedbackColors.light.goldAccent,
          HeritageFeedbackColors.dark.goldAccent,
          0.5,
        ),
      );
    });
  });
}
