import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mindora/theme/mindora_theme.dart';
import 'package:mindora/widgets/mindora_logo.dart';

void main() {
  group('MindoraLogo widget', () {
    testWidgets('renders crest-only variant cleanly', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: MindoraTheme.light,
          home: const Scaffold(
            body: Center(child: MindoraLogo.crest(crestSize: 64)),
          ),
        ),
      );

      expect(find.byType(HeritageArchCrest), findsOneWidget);
      expect(find.text('MINDORA'), findsNothing);
    });

    testWidgets('renders compactHeader lockup in light and dark themes', (
      tester,
    ) async {
      for (final theme in [MindoraTheme.light, MindoraTheme.dark]) {
        await tester.pumpWidget(
          MaterialApp(
            theme: theme,
            home: const Scaffold(
              body: Center(
                child: MindoraLogo.compactHeader(
                  subtitle: 'HERITAGE',
                  showSubtitle: true,
                ),
              ),
            ),
          ),
        );

        expect(find.byType(HeritageArchCrest), findsOneWidget);
        expect(find.text('MINDORA'), findsOneWidget);
        expect(find.text('HERITAGE'), findsOneWidget);
      }
    });

    testWidgets('renders vertical loginHero lockup with crest and tagline', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: MindoraTheme.dark,
          home: const Scaffold(
            body: Center(child: MindoraLogo.loginHero()),
          ),
        ),
      );

      expect(find.byType(HeritageArchCrest), findsOneWidget);
      expect(find.text('MINDORA'), findsOneWidget);
      expect(find.text('MINDFUL CLARITY & REFLECTION'), findsOneWidget);
      expect(find.byIcon(Icons.auto_awesome), findsOneWidget);
    });
  });
}
