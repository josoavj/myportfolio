import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:myportfolio/models/project.dart';

/// Couleur associée à une catégorie de projet.
Color categoryColor(ProjectCategory category) => switch (category) {
      ProjectCategory.mobile || ProjectCategory.desktop => Colors.blue,
      ProjectCategory.web => Colors.cyan,
      ProjectCategory.backend => Colors.orange,
      ProjectCategory.tools => Colors.teal,
    };

/// Icône associée à une catégorie de projet.
FaIconData categoryIcon(ProjectCategory category) => switch (category) {
      ProjectCategory.mobile => FontAwesomeIcons.mobileScreenButton,
      ProjectCategory.desktop => FontAwesomeIcons.desktop,
      ProjectCategory.web => FontAwesomeIcons.globe,
      ProjectCategory.backend => FontAwesomeIcons.server,
      ProjectCategory.tools => FontAwesomeIcons.screwdriverWrench,
    };
