import 'package:myportfolio/constants/home_section.dart';
import 'package:myportfolio/l10n/strings_fr.dart';
import 'package:myportfolio/models/project.dart';
import 'package:myportfolio/models/timeline_entry.dart';

/// Traductions disponibles. Les textes non redéfinis gardent le français
/// tant que la section correspondante n'est pas traduite.
class EnStrings extends FrStrings {
  const EnStrings();

  // Héros
  @override
  String get heroGreeting => 'Hi, I\'m';

  @override
  String get heroRole => 'Full stack developer';

  @override
  String get heroSpecialties => 'Mobile and backend';

  @override
  String get heroPhotoAlt => 'Portrait of Josoa Vonjiniaina';

  @override
  String get cvButton => 'My CV';

  @override
  String get cvUnavailable => 'CV not available yet';

  @override
  String get cvError => 'Could not open the CV';

  // Navigation
  @override
  String get menuLabel => 'Menu';

  @override
  String get openMenuLabel => 'Open menu';

  @override
  String get closeMenuLabel => 'Close menu';

  @override
  String get backToTopLabel => 'Back to top';

  @override
  String get navHeader => 'NAVIGATION';

  @override
  String sectionLabel(HomeSection section) => switch (section) {
        HomeSection.home => 'Home',
        HomeSection.about => 'About',
        HomeSection.journey => 'Journey',
        HomeSection.skills => 'Skills',
        HomeSection.projects => 'Projects',
        HomeSection.contact => 'Contact',
      };

  // À propos
  @override
  String get aboutTitle => 'Who am I?';

  @override
  String get aboutProfile =>
      'I\'m Josoa Vonjiniaina, a developer based in Madagascar, driven by a constant will to learn and to build. '
      'I specialise in the Flutter ecosystem (mobile apps and desktop software) and in backend architecture. I create and shape complete software solutions and applications. '
      '\n \n What matters most when I build? Polished, intuitive interfaces that stay smooth and responsive, with security considered from the very first line of code. '
      'My goal is not to ship something that merely works today, but to build a clean, scalable architecture able to absorb tomorrow\'s growth without losing quality. '
      '\n \n With my Master\'s in Computer Science and Telecommunications nearly complete, I put that craft to work on ambitious projects: designing new solutions from scratch, or improving existing ones to give users the best possible experience. '
      'My work on the APEXNova Labs side project embodies that vision through collaboration and open source.';

  @override
  String get aboutRankDescription =>
      'Among the most active (total contributions)';

  @override
  String get aboutReposLabel => 'Public Projects';

  @override
  String get aboutReposDescription => 'Repositories on GitHub';

  @override
  String get aboutCommitsDescription => 'Commits, PRs & issues';

  @override
  String get githubStatsError => 'Could not load GitHub stats';

  // Parcours
  @override
  String get journeyTitle => 'Journey';

  @override
  String get journeyProfessional => 'Professional';

  @override
  String get journeyAcademic => 'Academic';

  @override
  String get timelineShowDetails => 'Show details';

  @override
  String get timelineHideDetails => 'Hide details';

  @override
  String get timelineThesis => 'THESIS';

  @override
  String get timelineRelatedProjects => 'RELATED PROJECTS';

  @override
  String timelineStatus(TimelineStatus status) => switch (status) {
        TimelineStatus.ongoing => 'Ongoing',
        TimelineStatus.completed => 'Completed',
        TimelineStatus.obtained => 'Obtained',
        TimelineStatus.continuous => 'Continuous',
      };

  @override
  String openProjectLabel(String name) => 'Open project $name';

  // Compétences
  @override
  String get skillsTitle => 'Technical Expertise';

  @override
  String get skillsStatProjects => 'Major Projects';

  @override
  String get skillsStatYears => 'Years of Code';

  @override
  String get skillsStatSideProject => 'Side project';

  @override
  String get skillsGithubTitle => 'Open Source Activity';

  @override
  String get skillsGithubSubtitle =>
      'Live tracking of my GitHub contributions';

  // Projets
  @override
  String get projectsTitle => 'My Projects';

  @override
  String get projectsViewAll => 'View all projects';

  @override
  String allProjectsTitle(int count) => 'All projects ($count)';

  @override
  String get projectsEmpty => 'No project found';

  @override
  String get categoryAll => 'All';

  @override
  String categoryLabel(ProjectCategory category) => switch (category) {
        ProjectCategory.mobile => 'Mobile',
        ProjectCategory.desktop => 'Desktop',
        ProjectCategory.web => 'Web',
        ProjectCategory.backend => 'Backend',
        ProjectCategory.tools => 'Tools',
      };

  // Contact
  @override
  String get contactTitle => 'Get in touch';

  @override
  String get contactIntro => 'I\'m open to collaborations and conversations!';

  @override
  String get contactFormTitle => 'Send me a message';

  @override
  String get contactFieldName => 'Name';

  @override
  String get contactFieldEmail => 'Email';

  @override
  String get contactFieldMessage => 'Message';

  @override
  String get contactValidationName => 'Please enter your name';

  @override
  String get contactValidationEmail => 'Please enter a valid email address';

  @override
  String get contactValidationMessage =>
      'Your message is a bit short (10 characters minimum)';

  @override
  String get contactMailHint =>
      'Your mail app will open with the message ready to send.';

  @override
  String get contactSendButton => 'Send message';

  @override
  String get contactEmailCopied => 'Email address copied';

  @override
  String get contactOpeningMail => 'Opening your mail app…';

  @override
  String get contactCopyEmail => 'Copy email address';

  @override
  String get contactWhatsAppSubtitle => 'Direct message';

  @override
  String get contactLinkedInSubtitle => 'Professional network';

  @override
  String get contactSideProject => 'Side project · APEXNova Labs';

  @override
  String contactMailSubject(String name) => 'Portfolio contact - $name';

  @override
  String contactMailBody({
    required String name,
    required String email,
    required String message,
  }) =>
      'Name: $name\nEmail: $email\n\nMessage:\n$message';

  // Pied de page
  @override
  String get footerCopyright =>
      '© 2025 Josoa Vonjiniaina. All rights reserved.';

  @override
  String get footerBuiltWith => 'Built with Flutter';

  // Statistiques GitHub
  @override
  String get githubLoading => 'Loading GitHub stats...';

  @override
  String get githubDashboardTitle => 'GitHub dashboard';

  @override
  String githubUpdated(String date) => 'Updated $date';

  @override
  String get githubView => 'View';

  @override
  String get githubTotal => 'Total';

  @override
  String get githubThisYear => 'This year';

  @override
  String get githubStars => 'Stars';

  @override
  String get githubFollowers => 'Followers';

  @override
  String get githubAveragePerDay => 'Avg/day';

  @override
  String get githubContributionsByYear => 'Contributions by Year';

  @override
  String githubContributionTooltip(String year, int contributions) =>
      '$year\n$contributions contributions';

  @override
  String get githubPopularRepos => 'Popular Repos';

  @override
  String get githubTopLanguages => 'Top Languages';

  @override
  String get timeJustNow => 'just now';

  @override
  String timeMinutesAgo(int minutes) => '${minutes}m ago';

  @override
  String timeHoursAgo(int hours) => '${hours}h ago';

  @override
  String timeDaysAgo(int days) => '${days}d ago';

  @override
  String formatDate(DateTime date) =>
      'on ${date.day}/${date.month}/${date.year}';

  // Page détail projet
  @override
  String get backLabel => 'Back';

  @override
  String get detailBackToProjects => 'Back to projects';

  @override
  String get detailFacts => 'Fact sheet';

  @override
  String get detailLanguage => 'Main language';

  @override
  String get detailContext => 'Context and goal';

  @override
  String get detailSolution => 'Solution';

  @override
  String get detailArchitecture => 'Architecture';

  @override
  String get detailAbout => 'About';

  @override
  String get detailFeatures => 'Features';

  @override
  String get detailChallenges => 'Technical challenges';

  @override
  String get detailFigures => 'Key figures';

  @override
  String get detailRoadmap => 'Roadmap';

  @override
  String get detailLearnings => 'What I learned';

  @override
  String get detailStack => 'Tech stack';

  @override
  String get detailSourceCode => 'Source code';

  @override
  String get detailDemo => 'Demo';

  @override
  String get detailWebsite => 'Website';

  @override
  String get detailDocs => 'Documentation';

  @override
  String get detailRole => 'Role';

  @override
  String get detailPeriod => 'Period';

  @override
  String get detailOrigin => 'Context';

  @override
  String get detailRelatedProjects => 'Related projects';

  @override
  String get detailLanguages => 'LANGUAGES';

  @override
  String get detailOthers => 'Others';
}
