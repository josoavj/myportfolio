import 'package:flutter_test/flutter_test.dart';
import 'package:myportfolio/constants/app_data_en.dart';
import 'package:myportfolio/constants/app_data_fr.dart';
import 'package:myportfolio/models/project.dart';
import 'package:myportfolio/models/timeline_entry.dart';

void main() {
  const french = FrPortfolioData();
  const english = EnPortfolioData();

  test('both languages describe the same projects', () {
    final frenchNames = french.projects.map((p) => p.name).toList();
    final englishNames = english.projects.map((p) => p.name).toList();

    expect(englishNames, frenchNames);
  });

  test('both languages describe the same journey entries', () {
    // Les intitulés sont traduits : on compare le nombre d'étapes et leurs
    // statuts, qui doivent rester alignés.
    expect(english.professionalTimeline.map((e) => e.status),
        french.professionalTimeline.map((e) => e.status));
    expect(english.academicTimeline.map((e) => e.status),
        french.academicTimeline.map((e) => e.status));
  });

  test('project categories are typed', () {
    for (final project in [...french.projects, ...english.projects]) {
      expect(project.category, isA<ProjectCategory>());
    }
  });

  test('journey statuses are typed', () {
    final entries = [
      ...french.professionalTimeline,
      ...french.academicTimeline,
      ...english.professionalTimeline,
      ...english.academicTimeline,
    ];
    for (final entry in entries) {
      expect(entry.status, isA<TimelineStatus>(),
          reason: entry.title);
    }
  });

  test('language independent fields match between both datasets', () {
    for (var i = 0; i < french.projects.length; i++) {
      final fr = french.projects[i];
      final en = english.projects[i];

      expect(en.url, fr.url, reason: fr.name);
      expect(en.pageUrl, fr.pageUrl, reason: fr.name);
      expect(en.demoUrl, fr.demoUrl, reason: fr.name);
      expect(en.docsUrl, fr.docsUrl, reason: fr.name);
      expect(en.language, fr.language, reason: fr.name);
      expect(en.stars, fr.stars, reason: fr.name);
      expect(en.category, fr.category, reason: fr.name);
      expect(en.technologies, fr.technologies, reason: fr.name);
      expect(en.relatedProjects, fr.relatedProjects, reason: fr.name);
      expect(en.screenshots, fr.screenshots, reason: fr.name);
    }
  });

  test('english content differs from the french reference', () {
    expect(english.projects.first.description,
        isNot(french.projects.first.description));
    expect(english.skillsByCategory.keys, isNot(french.skillsByCategory.keys));
  });
}
