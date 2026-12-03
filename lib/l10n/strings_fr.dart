import 'package:myportfolio/l10n/app_strings.dart';

/// Textes de référence (français).
class FrStrings extends AppStrings {
  const FrStrings();

  @override
  String get appTitle => 'Josoa Vonjiniaina - Portfolio';

  @override
  String get heroGreeting => 'Hello, je suis';

  @override
  String get cvButton => 'Mon CV';

  @override
  String get aboutTitle => 'Qui suis-je ?';

  @override
  String get aboutProfile =>
      'Je suis Josoa Vonjiniaina, développeur basé à Madagascar. J\'avance avec la volonté constante d\'apprendre et d\'innover. '
      'Je me suis spécialisé dans l\'écosystème Flutter (apps mobiles & logiciels desktop) et les architectures backend. Je crée et façonne des solutions logicielles et applications complètes. '
      '\n \n Ma priorité quand je développe ? Concevoir des interfaces soignées et intuitives, fluide et réactive avec une sécurité pensée dès la première ligne de code. '
      'Mon objectif n\'est pas juste de livrer un produit qui marche aujourd\'hui, mais de bâtir une architecture propre et évolutive, capable d\'absorber la croissance de demain sans perdre en qualité. '
      '\n \n Sur le point d\'achever mon Master II en Informatique & Télécommunications, je mets ce savoir-faire au service de projets ambitieux qu\'il s\'agisse de concevoir de nouvelles solutions de zéro ou d\'optimiser l\'existant pour offrir la meilleure expérience possible aux utilisateurs. '
      'Mon engagement dans mon side project APEXNova Labs incarne cette vision à travers le développement collaboratif et l\'Open Source.';

  @override
  String get aboutRankLabel => 'GitHub Madagascar';

  @override
  String get aboutRankDescription =>
      'Parmi les plus actifs (Total contributions)';

  @override
  String get aboutReposLabel => 'Projets Publics';

  @override
  String get aboutReposDescription => 'Repositories sur GitHub';

  @override
  String get aboutCommitsLabel => 'Total Contributions';

  @override
  String get aboutCommitsDescription => 'Commits, PRs & Issues';

  @override
  String get githubStatsError => 'Erreur stats GitHub';
}
