import 'package:material_ui/material_ui.dart';

/// Statut d'une étape du parcours, indépendant de la langue d'affichage.
enum TimelineStatus { ongoing, completed, obtained, continuous }

/// Une étape du parcours (professionnel ou académique).
class TimelineEntry {
  final String title;
  final String organization;
  final String location;
  final String period;
  final String? duration;
  final String badge;
  final TimelineStatus status;
  final String summary;
  final List<String> highlights;
  final List<String> technologies;
  final List<String> relatedProjects;
  final String? thesisTitle;
  final IconData icon;

  /// Une étape en cours ou suivie en continu est encore active.
  bool get isOngoing =>
      status == TimelineStatus.ongoing || status == TimelineStatus.continuous;

  const TimelineEntry({
    required this.title,
    required this.organization,
    required this.location,
    required this.period,
    required this.badge,
    required this.status,
    required this.summary,
    required this.icon,
    this.duration,
    this.highlights = const [],
    this.technologies = const [],
    this.relatedProjects = const [],
    this.thesisTitle,
  });

  bool get hasDetails =>
      highlights.isNotEmpty ||
      technologies.isNotEmpty ||
      relatedProjects.isNotEmpty ||
      thesisTitle != null;
}
