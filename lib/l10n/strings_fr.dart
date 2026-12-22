import 'package:myportfolio/constants/home_section.dart';
import 'package:myportfolio/l10n/app_strings.dart';
import 'package:myportfolio/models/project.dart';
import 'package:myportfolio/models/timeline_entry.dart';

/// Textes de référence (français).
class FrStrings extends AppStrings {
  const FrStrings();

  @override
  String get appTitle => 'Josoa Vonjiniaina - Portfolio';

  // Héros
  @override
  String get heroGreeting => 'Hello, je suis';

  @override
  String get heroRole => 'Développeur full stack';

  @override
  String get heroSpecialties => 'Mobile et backend';

  @override
  String get heroPhotoAlt => 'Portrait de Josoa Vonjiniaina';

  @override
  String get cvButton => 'Mon CV';

  @override
  String get cvUnavailable => 'CV non disponible pour le moment';

  @override
  String get cvError => 'Erreur lors de l\'ouverture du CV';

  // Navigation
  @override
  String get menuLabel => 'Menu';

  @override
  String get openMenuLabel => 'Ouvrir le menu';

  @override
  String get closeMenuLabel => 'Fermer le menu';

  @override
  String get backToTopLabel => 'Retour en haut de la page';

  @override
  String get navHeader => 'NAVIGATION';

  @override
  String sectionLabel(HomeSection section) => switch (section) {
        HomeSection.home => 'Accueil',
        HomeSection.about => 'À propos',
        HomeSection.journey => 'Parcours',
        HomeSection.skills => 'Compétences',
        HomeSection.projects => 'Projets',
        HomeSection.contact => 'Contact',
      };

  // À propos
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

  // Parcours
  @override
  String get journeyTitle => 'Parcours';

  @override
  String get journeyProfessional => 'Professionnel';

  @override
  String get journeyAcademic => 'Académique';

  @override
  String get timelineShowDetails => 'Voir les détails';

  @override
  String get timelineHideDetails => 'Masquer les détails';

  @override
  String get timelineThesis => 'MÉMOIRE';

  @override
  String get timelineRelatedProjects => 'PROJETS LIÉS';

  @override
  String timelineStatus(TimelineStatus status) => switch (status) {
        TimelineStatus.ongoing => 'En cours',
        TimelineStatus.completed => 'Terminé',
        TimelineStatus.obtained => 'Obtenu',
        TimelineStatus.continuous => 'En continu',
      };

  @override
  String openProjectLabel(String name) => 'Ouvrir le projet $name';

  // Compétences
  @override
  String get skillsTitle => 'Expertise Technique';

  @override
  String get skillsStatProjects => 'Projets Majeurs';

  @override
  String get skillsStatYears => 'Années de Code';

  @override
  String get skillsStatSideProject => 'Side project';

  @override
  String get skillsGithubTitle => 'Activité Open Source';

  @override
  String get skillsGithubSubtitle =>
      'Suivi en temps réel de mes contributions GitHub';

  // Projets
  @override
  String get projectsTitle => 'Mes Projets';

  @override
  String get projectsViewAll => 'Voir tous les projets';

  @override
  String allProjectsTitle(int count) => 'Tous les projets ($count)';

  @override
  String get projectsEmpty => 'Aucun projet trouvé';

  @override
  String get categoryAll => 'Tous';

  @override
  String categoryLabel(ProjectCategory category) => switch (category) {
        ProjectCategory.mobile => 'Mobile',
        ProjectCategory.desktop => 'Desktop',
        ProjectCategory.web => 'Web',
        ProjectCategory.backend => 'Backend',
        ProjectCategory.tools => 'Outils',
      };

  // Contact
  @override
  String get contactTitle => 'Contactez-moi';

  @override
  String get contactIntro => 'Je suis ouvert aux collaborations et discussions !';

  @override
  String get contactFormTitle => 'Envoyez-moi un message';

  @override
  String get contactFieldName => 'Nom';

  @override
  String get contactFieldEmail => 'Email';

  @override
  String get contactFieldMessage => 'Message';

  @override
  String get contactValidationName => 'Indiquez votre nom';

  @override
  String get contactValidationEmail =>
      'Indiquez une adresse email valide';

  @override
  String get contactValidationMessage =>
      'Votre message est un peu court (10 caractères minimum)';

  @override
  String get contactMailHint =>
      'Votre application de messagerie s\'ouvrira avec le message prêt à envoyer.';

  @override
  String get contactSendButton => 'Envoyer le message';

  @override
  String get contactEmailCopied => 'Adresse email copiée';

  @override
  String get contactOpeningMail =>
      'Ouverture de votre application de messagerie…';

  @override
  String get contactCopyEmail => 'Copier l\'adresse email';

  @override
  String get contactWhatsAppSubtitle => 'Message direct';

  @override
  String get contactLinkedInSubtitle => 'Réseau professionnel';

  @override
  String get contactSideProject => 'Side project · APEXNova Labs';

  @override
  String contactMailSubject(String name) => 'Contact Portfolio - $name';

  @override
  String contactMailBody({
    required String name,
    required String email,
    required String message,
  }) =>
      'Nom: $name\nEmail: $email\n\nMessage:\n$message';

  // Pied de page
  @override
  String get footerCopyright =>
      '© 2025 Josoa Vonjiniaina. Tous droits réservés.';

  @override
  String get footerBuiltWith => 'Développé avec Flutter';

  // Statistiques GitHub
  @override
  String get githubLoading => 'Chargement des stats GitHub...';

  @override
  String get githubDashboardTitle => 'Tableau de bord GitHub';

  @override
  String githubUpdated(String date) => 'Mis à jour $date';

  @override
  String get githubView => 'Consulter';

  @override
  String get githubTotal => 'Total';

  @override
  String get githubThisYear => 'Cette Année';

  @override
  String get githubStars => 'Stars';

  @override
  String get githubFollowers => 'Followers';

  @override
  String get githubAveragePerDay => 'Avg/jour';

  @override
  String get githubContributionsByYear => 'Contributions par Année';

  @override
  String githubContributionTooltip(String year, int contributions) =>
      '$year\n$contributions contributions';

  @override
  String get githubPopularRepos => 'Repos Populaires';

  @override
  String get githubTopLanguages => 'Langages Principaux';

  @override
  String get timeJustNow => 'à l\'instant';

  @override
  String timeMinutesAgo(int minutes) => 'il y a ${minutes}m';

  @override
  String timeHoursAgo(int hours) => 'il y a ${hours}h';

  @override
  String timeDaysAgo(int days) => 'il y a ${days}j';

  @override
  String formatDate(DateTime date) =>
      'le ${date.day}/${date.month}/${date.year}';

  // Page détail projet
  @override
  String get backLabel => 'Retour';

  @override
  String get detailBackToProjects => 'Retour aux projets';

  @override
  String get detailFacts => 'Fiche';

  @override
  String get detailLanguage => 'Langage principal';

  @override
  String get detailContext => 'Contexte et objectif';

  @override
  String get detailSolution => 'Solution';

  @override
  String get detailArchitecture => 'Architecture';

  @override
  String get detailAbout => 'À propos';

  @override
  String get detailFeatures => 'Fonctionnalités';

  @override
  String get detailChallenges => 'Défis techniques';

  @override
  String get detailFigures => 'Chiffres clés';

  @override
  String get detailRoadmap => 'À venir';

  @override
  String get detailLearnings => 'Ce que j\'ai appris';

  @override
  String get detailStack => 'Stack technique';

  @override
  String get detailSourceCode => 'Code source';

  @override
  String get detailDemo => 'Démo';

  @override
  String get detailWebsite => 'Site officielle';

  @override
  String get detailDocs => 'Documentation';

  @override
  String get detailRole => 'Rôle';

  @override
  String get detailPeriod => 'Période';

  @override
  String get detailOrigin => 'Contexte';

  @override
  String get detailRelatedProjects => 'Projets liés';

  @override
  String get detailLanguages => 'LANGAGES';

  @override
  String get detailOthers => 'Autres';
}
