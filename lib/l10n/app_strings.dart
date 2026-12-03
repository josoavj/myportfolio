/// Textes affichés par l'application.
///
/// [EnStrings] étend [FrStrings] et ne redéfinit que les textes déjà
/// traduits : une section non traduite retombe sur le français.
abstract class AppStrings {
  const AppStrings();

  /// Titre de la fenêtre et de l'onglet.
  String get appTitle;

  // Héros
  String get heroGreeting;
  String get cvButton;

  // À propos
  String get aboutTitle;
  String get aboutProfile;
  String get aboutRankLabel;
  String get aboutRankDescription;
  String get aboutReposLabel;
  String get aboutReposDescription;
  String get aboutCommitsLabel;
  String get aboutCommitsDescription;
  String get githubStatsError;
}
