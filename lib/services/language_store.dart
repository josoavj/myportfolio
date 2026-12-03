import 'package:shared_preferences/shared_preferences.dart';
import 'package:myportfolio/l10n/language.dart';

/// Préférence de langue conservée sur l'appareil.
class PrefsLanguageStore implements LanguageStore {
  PrefsLanguageStore(this._preferences);

  static const String _key = 'app_language';

  final SharedPreferences _preferences;

  @override
  AppLanguage read() {
    final stored = _preferences.getString(_key);
    return AppLanguage.values.firstWhere(
      (language) => language.code == stored,
      orElse: () => AppLanguage.fr,
    );
  }

  @override
  Future<void> write(AppLanguage language) async {
    await _preferences.setString(_key, language.code);
  }
}
