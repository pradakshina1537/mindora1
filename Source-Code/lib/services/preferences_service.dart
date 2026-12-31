import 'package:shared_preferences/shared_preferences.dart';

/// Persists core Mindora user preferences locally across Android and Web.
class PreferencesService {
  PreferencesService(this._prefs);

  static const String _themeModeKey = 'mindora_theme_mode';
  static const String _onboardingCompleteKey = 'mindora_onboarding_complete';

  final SharedPreferences _prefs;

  /// Initializes [PreferencesService] using platform [SharedPreferences].
  static Future<PreferencesService> init() async {
    final prefs = await SharedPreferences.getInstance();
    return PreferencesService(prefs);
  }

  /// Reads the stored theme mode name (`system`, `light`, or `dark`).
  String get themeModeName => _prefs.getString(_themeModeKey) ?? 'system';

  /// Saves the preferred theme mode name.
  Future<bool> setThemeModeName(String modeName) =>
      _prefs.setString(_themeModeKey, modeName);

  /// Whether the user has completed initial Mindora onboarding.
  bool get isOnboardingComplete =>
      _prefs.getBool(_onboardingCompleteKey) ?? false;

  /// Marks onboarding as completed or pending.
  Future<bool> setOnboardingComplete(bool value) =>
      _prefs.setBool(_onboardingCompleteKey, value);
}
