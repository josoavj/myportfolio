import 'package:myportfolio/constants/home_section.dart';
import 'package:myportfolio/models/project.dart';
import 'package:myportfolio/models/timeline_entry.dart';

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
  String get heroRole;
  String get heroSpecialties;
  String get heroPhotoAlt;
  String get cvButton;
  String get cvUnavailable;
  String get cvError;

  // Navigation
  String get menuLabel;
  String get openMenuLabel;
  String get closeMenuLabel;
  String get backToTopLabel;
  String get navHeader;
  String sectionLabel(HomeSection section);

  // À propos
  String get aboutTitle;
  String get aboutProfile;
  String get aboutRankLabel;
  String get aboutRankDescription;
  String get aboutReposLabel;
  String get aboutReposDescription;
  String get aboutCommitsLabel;
  String get aboutCommitsDescription;

  // Parcours
  String get journeyTitle;
  String get journeyProfessional;
  String get journeyAcademic;
  String get timelineShowDetails;
  String get timelineHideDetails;
  String get timelineThesis;
  String get timelineRelatedProjects;
  String timelineStatus(TimelineStatus status);
  String openProjectLabel(String name);

  // Compétences
  String get skillsTitle;
  String get skillsStatProjects;
  String get skillsStatYears;
  String get skillsStatSideProject;
  String get skillsGithubTitle;
  String get skillsGithubSubtitle;

  // Projets
  String get projectsTitle;
  String get projectsViewAll;
  String allProjectsTitle(int count);
  String get projectsEmpty;
  String get categoryAll;
  String categoryLabel(ProjectCategory category);

  // Contact
  String get contactTitle;
  String get contactIntro;
  String get contactFormTitle;
  String get contactFieldName;
  String get contactFieldEmail;
  String get contactFieldMessage;
  String get contactValidationName;
  String get contactValidationEmail;
  String get contactValidationMessage;
  String get contactMailHint;
  String get contactSendButton;
  String get contactEmailCopied;
  String get contactOpeningMail;
  String get contactCopyEmail;
  String get contactWhatsAppSubtitle;
  String get contactLinkedInSubtitle;
  String get contactSideProject;
  String contactMailSubject(String name);
  String contactMailBody({
    required String name,
    required String email,
    required String message,
  });

  // Pied de page
  String get footerCopyright;
  String get footerBuiltWith;

  // Statistiques GitHub
  String get githubLoading;
  String get githubStatsError;
  String get githubDashboardTitle;
  String githubUpdated(String date);
  String get githubView;
  String get githubTotal;
  String get githubThisYear;
  String get githubStars;
  String get githubFollowers;
  String get githubAveragePerDay;
  String get githubContributionsByYear;
  String githubContributionTooltip(String year, int contributions);
  String get githubPopularRepos;
  String get githubTopLanguages;
  String get timeJustNow;
  String timeMinutesAgo(int minutes);
  String timeHoursAgo(int hours);
  String timeDaysAgo(int days);
  String formatDate(DateTime date);

  // Page détail projet
  String get backLabel;
  String get detailBackToProjects;
  String get detailFacts;
  String get detailLanguage;
  String get detailContext;
  String get detailSolution;
  String get detailArchitecture;
  String get detailAbout;
  String get detailFeatures;
  String get detailChallenges;
  String get detailFigures;
  String get detailRoadmap;
  String get detailLearnings;
  String get detailStack;
  String get detailSourceCode;
  String get detailDemo;
  String get detailWebsite;
  String get detailDocs;
  String get detailRole;
  String get detailPeriod;
  String get detailOrigin;
  String get detailRelatedProjects;
  String get detailLanguages;
  String get detailOthers;
}
