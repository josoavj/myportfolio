import 'package:flutter_test/flutter_test.dart';
import 'package:myportfolio/constants/home_section.dart';
import 'package:myportfolio/l10n/app_strings.dart';
import 'package:myportfolio/models/project.dart';
import 'package:myportfolio/models/timeline_entry.dart';
import 'package:myportfolio/l10n/strings_en.dart';
import 'package:myportfolio/l10n/strings_fr.dart';

List<String> _allStrings(AppStrings strings) => [
      strings.appTitle,
      strings.heroGreeting,
      strings.heroRole,
      strings.heroSpecialties,
      strings.heroPhotoAlt,
      strings.cvButton,
      strings.cvUnavailable,
      strings.cvError,
      strings.menuLabel,
      strings.openMenuLabel,
      strings.closeMenuLabel,
      strings.backToTopLabel,
      strings.navHeader,
      for (final section in HomeSection.values) strings.sectionLabel(section),
      strings.aboutTitle,
      strings.aboutProfile,
      strings.aboutRankLabel,
      strings.aboutRankDescription,
      strings.aboutReposLabel,
      strings.aboutReposDescription,
      strings.aboutCommitsLabel,
      strings.aboutCommitsDescription,
      strings.githubStatsError,
      strings.journeyTitle,
      strings.journeyProfessional,
      strings.journeyAcademic,
      strings.timelineShowDetails,
      strings.timelineHideDetails,
      strings.timelineThesis,
      strings.timelineRelatedProjects,
      for (final status in TimelineStatus.values)
        strings.timelineStatus(status),
      strings.openProjectLabel('myportfolio'),
      strings.skillsTitle,
      strings.skillsStatProjects,
      strings.skillsStatYears,
      strings.skillsStatSideProject,
      strings.skillsGithubTitle,
      strings.skillsGithubSubtitle,
      strings.projectsTitle,
      strings.projectsViewAll,
      strings.allProjectsTitle(3),
      strings.projectsEmpty,
      strings.categoryAll,
      for (final category in ProjectCategory.values)
        strings.categoryLabel(category),
      strings.contactTitle,
      strings.contactIntro,
      strings.contactFormTitle,
      strings.contactFieldName,
      strings.contactFieldEmail,
      strings.contactFieldMessage,
      strings.contactValidationName,
      strings.contactValidationEmail,
      strings.contactValidationMessage,
      strings.contactMailHint,
      strings.contactSendButton,
      strings.contactEmailCopied,
      strings.contactOpeningMail,
      strings.contactCopyEmail,
      strings.contactWhatsAppSubtitle,
      strings.contactLinkedInSubtitle,
      strings.contactSideProject,
      strings.contactMailSubject('Josoa'),
      strings.contactMailBody(name: 'a', email: 'b', message: 'c'),
      strings.footerCopyright,
      strings.footerBuiltWith,
      strings.githubLoading,
      strings.githubStatsError,
      strings.githubDashboardTitle,
      strings.githubUpdated('today'),
      strings.githubView,
      strings.githubTotal,
      strings.githubThisYear,
      strings.githubStars,
      strings.githubFollowers,
      strings.githubAveragePerDay,
      strings.githubContributionsByYear,
      strings.githubContributionTooltip('2025', 12),
      strings.githubPopularRepos,
      strings.githubTopLanguages,
      strings.timeJustNow,
      strings.timeMinutesAgo(5),
      strings.timeHoursAgo(2),
      strings.timeDaysAgo(3),
      strings.formatDate(DateTime(2025, 4, 6)),
      strings.backLabel,
      strings.detailBackToProjects,
      strings.detailFacts,
      strings.detailLanguage,
      strings.detailContext,
      strings.detailSolution,
      strings.detailArchitecture,
      strings.detailAbout,
      strings.detailFeatures,
      strings.detailChallenges,
      strings.detailFigures,
      strings.detailRoadmap,
      strings.detailLearnings,
      strings.detailStack,
      strings.detailSourceCode,
      strings.detailDemo,
      strings.detailWebsite,
      strings.detailDocs,
      strings.detailRole,
      strings.detailPeriod,
      strings.detailOrigin,
      strings.detailRelatedProjects,
      strings.detailLanguages,
      strings.detailOthers,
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
    expect(english.heroRole, isNot(french.heroRole));
    expect(english.heroSpecialties, isNot(french.heroSpecialties));
    expect(english.heroPhotoAlt, isNot(french.heroPhotoAlt));
    expect(english.aboutTitle, isNot(french.aboutTitle));
    expect(english.aboutProfile, isNot(french.aboutProfile));
    expect(english.sectionLabel(HomeSection.home),
        isNot(french.sectionLabel(HomeSection.home)));
    expect(english.journeyTitle, isNot(french.journeyTitle));
    expect(english.timelineStatus(TimelineStatus.ongoing),
        isNot(french.timelineStatus(TimelineStatus.ongoing)));
    expect(english.projectsViewAll, isNot(french.projectsViewAll));
    expect(english.contactSendButton, isNot(french.contactSendButton));
    expect(english.footerCopyright, isNot(french.footerCopyright));
    expect(english.githubDashboardTitle,
        isNot(french.githubDashboardTitle));
    expect(english.detailContext, isNot(french.detailContext));
  });

  test('proper nouns and figures are kept as is', () {
    expect(english.appTitle, french.appTitle);
    expect(english.aboutRankLabel, french.aboutRankLabel);
    expect(english.aboutCommitsLabel, french.aboutCommitsLabel);
    expect(english.contactFieldEmail, french.contactFieldEmail);
    expect(english.githubTotal, french.githubTotal);
    expect(english.contactSideProject, french.contactSideProject);
  });

  test('no em dash in displayed strings', () {
    for (final entry in languages.entries) {
      for (final value in _allStrings(entry.value)) {
        expect(value.contains('—'), isFalse,
            reason: '${entry.key}: em dash in "$value"');
      }
    }
  });
}
