import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myportfolio/constants/app_constants.dart';
import 'package:myportfolio/constants/home_section.dart';
import 'package:myportfolio/l10n/app_strings.dart';
import 'package:myportfolio/l10n/language.dart';
import 'package:myportfolio/utils/app_theme.dart';

/// Barre du haut flottante et centrée :
/// - Initiales « JV » en blanc sans fond à gauche
/// - Bouton « Menu » épuré à droite
/// - Le tout contenu dans un bloc rectangulaire aux coins arrondis
/// - Popup de navigation qui s'affiche sous la barre (aligné à droite sur desktop, centré sur mobile)
class TopBar extends ConsumerStatefulWidget {
  final Map<HomeSection, GlobalKey> sections;
  final ScrollController scrollController;

  const TopBar({
    super.key,
    required this.sections,
    required this.scrollController,
  });

  @override
  ConsumerState<TopBar> createState() => _TopBarState();
}

class _TopBarState extends ConsumerState<TopBar> {
  bool _scrolled = false;

  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_onScroll);
    super.dispose();
  }

  void _onScroll() {
    final controller = widget.scrollController;
    final scrolled = controller.hasClients && controller.offset > 8;
    if (scrolled != _scrolled) {
      setState(() => _scrolled = scrolled);
    }
  }

  HomeSection _currentSection() {
    var current = HomeSection.home;
    var closest = double.infinity;
    for (final section in HomeSection.values) {
      final context = widget.sections[section]?.currentContext;
      if (context == null) continue;
      final box = context.findRenderObject() as RenderBox?;
      if (box == null || !box.attached) continue;
      final distance = box.localToGlobal(Offset.zero).dy.abs();
      if (distance < closest) {
        closest = distance;
        current = section;
      }
    }
    return current;
  }

  void _scrollToSection(HomeSection section) {
    final context = widget.sections[section]?.currentContext;
    if (context == null) return;
    Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutCubic,
    );
  }

  void _scrollToTop() {
    if (!widget.scrollController.hasClients) return;
    widget.scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutCubic,
    );
  }

  Future<void> _openMenu(AppStrings strings) async {
    final active = _currentSection();
    final isMobile = MediaQuery.sizeOf(context).width < 600;

    final selected = await showGeneralDialog<HomeSection>(
      context: context,
      barrierDismissible: true,
      barrierLabel: strings.closeMenuLabel,
      barrierColor:
          isMobile ? Colors.black.withValues(alpha: 0.5) : Colors.transparent,
      transitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (context, animation, secondaryAnimation) {
        return _MenuPanel(
          sections: HomeSection.values,
          activeSection: active,
          strings: strings,
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        final curved =
            CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, -0.04),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    );
    if (selected != null && mounted) {
      _scrollToSection(selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = ref.watch(stringsProvider);
    final isMobile = MediaQuery.sizeOf(context).width < 600;

    return Material(
      type: MaterialType.transparency,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 12 : 20,
            vertical: 12,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: AppConstants.secondaryDark
                      .withValues(alpha: _scrolled ? 0.94 : 0.85),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color:
                        Colors.blue.withValues(alpha: _scrolled ? 0.35 : 0.20),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.35),
                      blurRadius: 16,
                      spreadRadius: 1,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    _buildLogo(strings),
                    const Spacer(),
                    _buildLanguageSwitch(),
                    const SizedBox(width: 10),
                    _buildMenuButton(strings),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogo(AppStrings strings) {
    return Semantics(
      button: true,
      label: strings.backToTopLabel,
      child: InkWell(
        onTap: _scrollToTop,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          child: Text(
            'JV',
            style: AppTheme.lexendRegular(
              20,
              color: Colors.white,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageSwitch() {
    final currentLanguage = ref.watch(languageProvider);

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final language in AppLanguage.values)
            _LanguageButton(
              language: language,
              isSelected: language == currentLanguage,
              onTap: () =>
                  ref.read(languageProvider.notifier).setLanguage(language),
            ),
        ],
      ),
    );
  }

  Widget _buildMenuButton(AppStrings strings) {
    return Semantics(
      button: true,
      label: strings.openMenuLabel,
      child: InkWell(
        onTap: () => _openMenu(strings),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.menu_rounded, color: Colors.white, size: 20),
              const SizedBox(width: 8),
              Text(
                strings.menuLabel,
                style: AppTheme.lexendRegular(
                  14,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuPanel extends StatelessWidget {
  final List<HomeSection> sections;
  final HomeSection activeSection;
  final AppStrings strings;

  const _MenuPanel({
    required this.sections,
    required this.activeSection,
    required this.strings,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isMobile = size.width < 600;
    final panelWidth = isMobile ? size.width - 24 : 340.0;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          top: isMobile ? 76 : 84,
          left: isMobile ? 12 : 0,
          right: isMobile ? 12 : 0,
        ),
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Align(
              alignment: isMobile ? Alignment.topCenter : Alignment.topRight,
              child: CallbackShortcuts(
                bindings: {
                  const SingleActivator(LogicalKeyboardKey.escape): () =>
                      Navigator.of(context).pop(),
                },
                child: Focus(
                  autofocus: true,
                  child: Material(
                    color: AppConstants.secondaryDark,
                    elevation: 16,
                    borderRadius: BorderRadius.circular(20),
                    clipBehavior: Clip.antiAlias,
                    child: Container(
                      width: panelWidth,
                      decoration: BoxDecoration(
                        color: AppConstants.secondaryDark,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.blue.withValues(alpha: 0.3),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.5),
                            blurRadius: 20,
                            spreadRadius: 2,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildHeader(context),
                            const SizedBox(height: 4),
                            for (final (index, section) in sections.indexed)
                              _MenuItem(
                                index: index + 1,
                                label: strings.sectionLabel(section),
                                isActive: section == activeSection,
                                onTap: () =>
                                    Navigator.of(context).pop(section),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Row(
        children: [
          Text(
            strings.navHeader,
            style: AppTheme.lexendRegular(
              11,
              color: Colors.grey.shade500,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          IconButton(
            tooltip: strings.closeMenuLabel,
            icon: const Icon(Icons.close, color: Colors.white70, size: 22),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final int index;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _MenuItem({
    required this.index,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isActive,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: BoxDecoration(
            color: isActive
                ? Colors.blue.withValues(alpha: 0.14)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 28,
                child: Text(
                  index.toString().padLeft(2, '0'),
                  style: AppTheme.lexendRegular(
                    12,
                    color: isActive ? Colors.blue.shade300 : Colors.grey,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  label,
                  style: AppTheme.lexendRegular(
                    16,
                    color: isActive ? Colors.blue.shade200 : Colors.white,
                    fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                  ),
                ),
              ),
              if (isActive)
                Icon(Icons.circle, size: 8, color: Colors.blue.shade300),
            ],
          ),
        ),
      ),
    );
  }
}

class _LanguageButton extends StatelessWidget {
  final AppLanguage language;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageButton({
    required this.language,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isSelected,
      label: language.label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: isSelected
                ? Colors.blue.withValues(alpha: 0.25)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Text(
            language.code.toUpperCase(),
            style: AppTheme.lexendRegular(
              11,
              color: isSelected ? Colors.white : Colors.white60,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
