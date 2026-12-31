import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'services/preferences_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferencesService = await PreferencesService.init();
  runApp(MindoraApp(preferencesService: preferencesService));
}
