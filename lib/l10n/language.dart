import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myportfolio/l10n/app_strings.dart';
import 'package:myportfolio/l10n/strings_en.dart';
import 'package:myportfolio/l10n/strings_fr.dart';

enum AppLanguage {
  fr('fr', 'Français'),
  en('en', 'English');

  const AppLanguage(this.code, this.label);

  final String code;

  /// Nom de la langue dans sa propre langue, pour les lecteurs d'écran.
  final String label;

  Locale get locale => Locale(code);
}

/// Accès à la préférence enregistrée. Surchargé au démarrage et en test.
abstract class LanguageStore {
  AppLanguage read();
  Future<void> write(AppLanguage language);
}

final languageStoreProvider = Provider<LanguageStore>(
  (ref) => throw UnimplementedError(
    'languageStoreProvider must be overridden',
  ),
);

class LanguageNotifier extends Notifier<AppLanguage> {
  @override
  AppLanguage build() => ref.read(languageStoreProvider).read();

  void setLanguage(AppLanguage language) {
    if (state == language) return;
    state = language;
    // Préférence de confort : une écriture échouée ne doit pas bloquer l'UI.
    unawaited(ref.read(languageStoreProvider).write(language));
  }
}

final languageProvider = NotifierProvider<LanguageNotifier, AppLanguage>(
  LanguageNotifier.new,
);

final stringsProvider = Provider<AppStrings>((ref) {
  return switch (ref.watch(languageProvider)) {
    AppLanguage.fr => const FrStrings(),
    AppLanguage.en => const EnStrings(),
  };
});
