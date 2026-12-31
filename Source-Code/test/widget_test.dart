import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mindora/app.dart';
import 'package:mindora/services/preferences_service.dart';
import 'package:mindora/widgets/mindora_logo.dart';

void main() {
  testWidgets('MindoraApp renders MindoraLogo lockups and persists theme mode', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefsService = await PreferencesService.init();

    await tester.pumpWidget(MindoraApp(preferencesService: prefsService));

    expect(find.byType(MindoraLogo), findsNWidgets(2));
    expect(find.byType(HeritageArchCrest), findsNWidgets(2));
    expect(find.text('Welcome to Mindora'), findsOneWidget);
    expect(prefsService.themeModeName, 'system');

    await tester.tap(find.byIcon(Icons.brightness_auto_outlined));
    await tester.pump();

    expect(prefsService.themeModeName, 'light');
    expect(find.byIcon(Icons.light_mode_outlined), findsOneWidget);

    await tester.tap(find.byIcon(Icons.light_mode_outlined));
    await tester.pump();

    expect(prefsService.themeModeName, 'dark');
    expect(find.byIcon(Icons.dark_mode_outlined), findsOneWidget);
  });
}
