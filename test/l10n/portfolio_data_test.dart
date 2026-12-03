import 'package:flutter_test/flutter_test.dart';
import 'package:myportfolio/constants/app_data_en.dart';
import 'package:myportfolio/constants/app_data_fr.dart';

void main() {
  const french = FrPortfolioData();
  const english = EnPortfolioData();

  test('both languages describe the same projects', () {
    final frenchNames = french.projects.map((p) => p.name).toList();
    final englishNames = english.projects.map((p) => p.name).toList();

    expect(englishNames, frenchNames);
  });

  test('both languages describe the same journey entries', () {
    expect(english.professionalTimeline.length,
        french.professionalTimeline.length);
    expect(english.academicTimeline.length, french.academicTimeline.length);
  });

  test('project categories are language independent ids', () {
    const ids = {'mobile', 'desktop', 'web', 'backend', 'tools'};
    for (final project in [...french.projects, ...english.projects]) {
      expect(ids, contains(project.category),
          reason: '${project.name} has category "${project.category}"');
    }
  });

  test('journey statuses are language independent ids', () {
    const ids = {'ongoing', 'completed', 'obtained', 'continuous'};
    final entries = [
      ...french.professionalTimeline,
      ...french.academicTimeline,
      ...english.professionalTimeline,
      ...english.academicTimeline,
    ];
    for (final entry in entries) {
      final status = entry.status;
      expect(status, isNotNull);
      expect(ids, contains(status), reason: '${entry.title}: "$status"');
    }
  });

  test('english content differs from the french reference', () {
    expect(english.projects.first.description,
        isNot(french.projects.first.description));
    expect(english.skillsByCategory.keys, isNot(french.skillsByCategory.keys));
  });
}
