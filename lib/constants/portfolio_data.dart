import 'package:myportfolio/models/project.dart';
import 'package:myportfolio/models/skill.dart';
import 'package:myportfolio/models/timeline_entry.dart';

/// Jeu de données exposé aux pages, dans la langue courante.
abstract class PortfolioData {
  List<TimelineEntry> get professionalTimeline;
  List<TimelineEntry> get academicTimeline;
  List<Project> get projects;
  Map<String, List<Skill>> get skillsByCategory;
}
