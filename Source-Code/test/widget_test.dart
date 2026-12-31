import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mindora/app.dart';
import 'package:mindora/providers/app_state.dart';
import 'package:mindora/screens/login_screen.dart';
import 'package:mindora/services/progress_storage_service.dart';
import 'package:mindora/widgets/mindora_logo.dart';

void main() {
  testWidgets(
      'MindoraApp switches reactively between LoginScreen and HomeShell',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final storage = await ProgressStorageService.init();
    final appState = AppState(storage: storage);
    await appState.hydrate();

    await tester.pumpWidget(MindoraApp(appState: appState));

    // Starts on LoginScreen when no active user is signed in
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.byType(MindoraLogo), findsOneWidget);

    // Continue as Guest switches reactively to HomeShell
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('login_guest_button')));
    await tester.pumpAndSettle();

    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Guest Explorer'), findsOneWidget);

    // Sign out from SavedSettingsScreen switches back to LoginScreen
    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign Out'));
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
  });
}
