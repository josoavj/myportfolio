import 'package:flutter_test/flutter_test.dart';
import 'package:myportfolio/l10n/app_strings.dart';
import 'package:myportfolio/l10n/strings_en.dart';
import 'package:myportfolio/l10n/strings_fr.dart';

List<String> _allStrings(AppStrings strings) => [
      strings.appTitle,
      strings.heroGreeting,
      strings.cvButton,
      strings.aboutTitle,
      strings.aboutProfile,
      strings.aboutRankLabel,
      strings.aboutRankDescription,
      strings.aboutReposLabel,
      strings.aboutReposDescription,
      strings.aboutCommitsLabel,
      strings.aboutCommitsDescription,
      strings.githubStatsError,
    ];

void main() {
  const french = FrStrings();
  const english = EnStrings();
  final languages = <String, AppStrings>{'fr': french, 'en': english};

  test('every string is filled in every language', () {
    for (final entry in languages.entries) {
      for (final value in _allStrings(entry.value)) {
        expect(value.trim(), isNotEmpty, reason: '${entry.key}: empty string');
      }
    }
  });

  test('translated sections differ from the french reference', () {
    expect(english.heroGreeting, isNot(french.heroGreeting));
    expect(english.aboutTitle, isNot(french.aboutTitle));
    expect(english.aboutProfile, isNot(french.aboutProfile));
  });

  test('proper nouns and figures are kept as is', () {
    expect(english.appTitle, french.appTitle);
    expect(english.aboutRankLabel, french.aboutRankLabel);
    expect(english.aboutCommitsLabel, french.aboutCommitsLabel);
  });
}
