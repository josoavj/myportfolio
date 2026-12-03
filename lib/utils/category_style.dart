import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

/// Couleur associée à une catégorie de projet.
Color categoryColor(String category) {
  switch (category) {
    case 'mobile':
    case 'desktop':
      return Colors.blue;
    case 'web':
      return Colors.cyan;
    case 'backend':
      return Colors.orange;
    case 'tools':
      return Colors.teal;
    default:
      return Colors.grey;
  }
}

/// Icône associée à une catégorie de projet.
FaIconData categoryIcon(String category) {
  switch (category) {
    case 'mobile':
      return FontAwesomeIcons.mobileScreenButton;
    case 'desktop':
      return FontAwesomeIcons.desktop;
    case 'web':
      return FontAwesomeIcons.globe;
    case 'backend':
      return FontAwesomeIcons.server;
    case 'tools':
      return FontAwesomeIcons.screwdriverWrench;
    case 'all':
      return FontAwesomeIcons.tableCells;
    default:
      return FontAwesomeIcons.cube;
  }
}
