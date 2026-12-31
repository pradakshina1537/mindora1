import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mindora/app.dart';
import 'package:mindora/providers/app_state.dart';
import 'package:mindora/services/progress_storage_service.dart';
import 'package:mindora/widgets/mindora_logo.dart';

void main() {
  testWidgets('MindoraApp hydrates AppState and renders HomeShell', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final storage = await ProgressStorageService.init();
    final appState = AppState(storage: storage);
    await appState.hydrate(autoGuestFallback: true);

    await tester.pumpWidget(MindoraApp(appState: appState));

    expect(find.byType(MindoraLogo), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Guest Explorer'), findsOneWidget);
  });
}
