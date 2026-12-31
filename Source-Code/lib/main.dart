import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'providers/app_state.dart';
import 'services/progress_storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = await ProgressStorageService.init();
  final appState = AppState(storage: storage);
  await appState.hydrate(autoGuestFallback: true);
  runApp(MindoraApp(appState: appState));
}
