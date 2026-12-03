import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myportfolio/l10n/language.dart';
import 'package:myportfolio/l10n/strings_en.dart';
import 'package:myportfolio/l10n/strings_fr.dart';

class _FakeLanguageStore implements LanguageStore {
  _FakeLanguageStore(this.stored);

  AppLanguage stored;
  int writes = 0;

  @override
  AppLanguage read() => stored;

  @override
  Future<void> write(AppLanguage language) async {
    writes++;
    stored = language;
  }
}

ProviderContainer _createContainer(_FakeLanguageStore store) {
  final container = ProviderContainer(
    overrides: [languageStoreProvider.overrideWithValue(store)],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  test('notifier starts from the stored language', () {
    final container = _createContainer(_FakeLanguageStore(AppLanguage.en));

    expect(container.read(languageProvider), AppLanguage.en);
  });

  test('setLanguage updates the state and stores the choice', () {
    final store = _FakeLanguageStore(AppLanguage.fr);
    final container = _createContainer(store);

    container.read(languageProvider.notifier).setLanguage(AppLanguage.en);

    expect(container.read(languageProvider), AppLanguage.en);
    expect(store.stored, AppLanguage.en);
  });

  test('setting the current language again does not write the store', () {
    final store = _FakeLanguageStore(AppLanguage.en);
    final container = _createContainer(store);
    final notifier = container.read(languageProvider.notifier);

    notifier.setLanguage(AppLanguage.fr);
    notifier.setLanguage(AppLanguage.fr);

    expect(store.writes, 1);
    expect(store.stored, AppLanguage.fr);
  });

  test('stringsProvider returns the strings of the selected language', () {
    final container = _createContainer(_FakeLanguageStore(AppLanguage.fr));

    expect(container.read(stringsProvider), isA<FrStrings>());

    container.read(languageProvider.notifier).setLanguage(AppLanguage.en);

    expect(container.read(stringsProvider), isA<EnStrings>());
  });
}
