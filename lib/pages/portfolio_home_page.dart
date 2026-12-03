import 'package:material_ui/material_ui.dart';
import 'package:myportfolio/pages/about_section.dart';
import 'package:myportfolio/pages/contact_section.dart';
import 'package:myportfolio/pages/footer_section.dart';
import 'package:myportfolio/pages/header_section.dart';
import 'package:myportfolio/pages/journey_section.dart';
import 'package:myportfolio/pages/projects_section.dart';
import 'package:myportfolio/pages/skills_section.dart';
import 'package:myportfolio/widgets/animated_scroll_section.dart';
import 'package:myportfolio/widgets/top_bar.dart';

class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({super.key});

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late ScrollController _scrollController;

  /// Construit le contenu sous le héros au frame suivant : le navigateur
  /// peint le premier écran sans attendre la mise en page des autres sections.
  bool _isBodyReady = false;

  /// Une clé par section, dans l'ordre des libellés de `AppStrings.sections`.
  final List<GlobalKey> _sectionKeys = [
    GlobalKey(), // Accueil
    GlobalKey(), // À propos
    GlobalKey(), // Parcours
    GlobalKey(), // Compétences
    GlobalKey(), // Projets
    GlobalKey(), // Contact
  ];

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _controller.forward();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _isBodyReady = true);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Scrollbar(
            controller: _scrollController,
            thickness: 8,
            radius: const Radius.circular(10),
            interactive: true,
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  HeaderSection(key: _sectionKeys[0]),
                  _buildSection(
                    key: _sectionKeys[1],
                    child: const AboutSection(),
                  ),
                  _buildSection(
                    key: _sectionKeys[2],
                    child: const JourneySection(),
                  ),
                  _buildSection(
                    key: _sectionKeys[3],
                    child: const SkillsSection(),
                  ),
                  _buildSection(
                    key: _sectionKeys[4],
                    child: const ProjectsSection(),
                  ),
                  _buildSection(
                    key: _sectionKeys[5],
                    child: const ContactSection(),
                  ),
                  const FooterSection(),
                ],
              ),
            ),
          ),
          // Barre du haut : JV à gauche, menu à droite (tous écrans)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: TopBar(
              sections: _sectionKeys,
              scrollController: _scrollController,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required GlobalKey key,
    required Widget child,
    Color? color,
  }) {
    return Container(
      key: key,
      width: double.infinity,
      color: color,
      child: AnimatedScrollSection(
        scrollController: _scrollController,
        child: _isBodyReady ? child : const SizedBox.shrink(),
      ),
    );
  }
}
