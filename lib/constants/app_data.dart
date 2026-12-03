import 'package:myportfolio/constants/app_data_en.dart';
import 'package:myportfolio/constants/app_data_fr.dart';
import 'package:myportfolio/constants/portfolio_data.dart';
import 'package:myportfolio/l10n/language.dart';

/// Point d'entrée du contenu du portfolio : choisit le jeu de données
/// correspondant à la langue courante.
class AppData {
  const AppData._();

  static PortfolioData of(AppLanguage language) => switch (language) {
        AppLanguage.fr => const FrPortfolioData(),
        AppLanguage.en => const EnPortfolioData(),
      };
}
