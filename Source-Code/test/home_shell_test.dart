import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mindora/app.dart';
import 'package:mindora/providers/app_state.dart';
import 'package:mindora/services/progress_storage_service.dart';
import 'package:mindora/widgets/daily_spotlight_card.dart';

void main() {
  testWidgets(
      'HomeShell displays 5 destinations, preserves IndexedStack state, and updates header pills',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final storage = await ProgressStorageService.init();
    final appState = AppState(storage: storage);
    await appState.hydrate(autoGuestFallback: true);

    await tester.pumpWidget(MindoraApp(appState: appState));

    // 5 NavigationBar destinations
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Quiz'), findsOneWidget);
    expect(find.text('Scores'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);

    // Header streak, theme, and profile pills
    expect(find.byKey(const Key('header_streak_pill')), findsOneWidget);
    expect(find.byKey(const Key('header_theme_pill')), findsOneWidget);
    expect(find.byKey(const Key('header_profile_pill')), findsOneWidget);

    // DailySpotlightCard visible in Explore
    expect(find.byType(DailySpotlightCard), findsOneWidget);

    // Enter a live search query in Explore, switch to Saved & back -> preserved via IndexedStack
    await tester.enterText(find.byType(TextField).first, 'Rosetta');
    await tester.pump();
    expect(find.text('Fieldbook Archive (1)'), findsOneWidget);

    await tester.tap(find.text('Saved'));
    await tester.pump();
    expect(find.text('Bookmarked Topics (0)'), findsOneWidget);

    await tester.tap(find.text('Explore'));
    await tester.pump();
    expect(find.text('Fieldbook Archive (1)'), findsOneWidget);

    // Cycle theme via header theme pill
    expect(find.text('Auto'), findsOneWidget);
    await tester.tap(find.byKey(const Key('header_theme_pill')));
    await tester.pump();
    expect(find.text('Light'), findsOneWidget);
    expect(appState.themeMode, ThemeMode.light);
  });
}
