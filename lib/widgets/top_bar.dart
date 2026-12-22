import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myportfolio/constants/app_constants.dart';
import 'package:myportfolio/constants/home_section.dart';
import 'package:myportfolio/l10n/app_strings.dart';
import 'package:myportfolio/l10n/language.dart';
import 'package:myportfolio/utils/app_theme.dart';

/// Barre du haut pleine largeur, collée en haut, hauteur 64 px :
/// - « JV » à gauche, liens de section au centre sur grand écran
/// - Commutateur de langue à droite, bouton menu rond sur petit écran
/// - Filet court centré en bas, bleu vers cyan, qui sert de progression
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

class _TopBarState extends ConsumerState<TopBar>
    with SingleTickerProviderStateMixin {
  static const double _wideBreakpoint = 900;
  static const double _barHeight = 64;
  static const double _entranceShift = 16;
  static const Duration _barDuration = Duration(milliseconds: 220);
  static const Duration _menuDuration = Duration(milliseconds: 260);
  static const Duration _menuCloseDuration = Duration(milliseconds: 180);
  static const double _glassBlur = 20;

  late final AnimationController _entrance;
  bool _scrolled = false;
  bool _isMenuOpen = false;
  HomeSection _activeSection = HomeSection.home;

  @override
  void initState() {
    super.initState();
    _entrance = AnimationController(
      duration: const Duration(milliseconds: 350),
      vsync: this,
    )..forward();
    widget.scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_onScroll);
    _entrance.dispose();
    super.dispose();
  }

  void _onScroll() {
    final controller = widget.scrollController;
    if (!controller.hasClients) return;

    final scrolled = controller.position.pixels > 8;
    final active = _currentSection();
    if (scrolled != _scrolled || active != _activeSection) {
      setState(() {
        _scrolled = scrolled;
        _activeSection = active;
      });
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
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    setState(() => _isMenuOpen = true);

    final selected = await Navigator.of(context).push<HomeSection>(
      _MenuRoute(
        sections: HomeSection.values,
        activeSection: _activeSection,
        strings: strings,
        transitionDuration: reducedMotion ? Duration.zero : _menuDuration,
        reverseTransitionDuration:
            reducedMotion ? Duration.zero : _menuCloseDuration,
      ),
    );
    if (!mounted) return;
    setState(() => _isMenuOpen = false);
    if (selected != null) {
      _scrollToSection(selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = ref.watch(stringsProvider);
    final size = MediaQuery.sizeOf(context);
    final isWide = size.width >= _wideBreakpoint;
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    final topInset = MediaQuery.paddingOf(context).top;
    final barHeight = _barHeight + topInset;
    final topAlpha = _isMenuOpen ? 1.0 : (_scrolled ? 0.74 : 0.60);
    final bottomAlpha = _isMenuOpen ? 1.0 : (_scrolled ? 0.52 : 0.34);

    Widget withGlass(Widget child) {
      if (_isMenuOpen) return child;
      return ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: _glassBlur, sigmaY: _glassBlur),
          child: child,
        ),
      );
    }

    final bar = SizedBox(
      width: double.infinity,
      height: barHeight,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Color(0x66000000),
              blurRadius: 28,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: withGlass(
          AnimatedContainer(
            duration: reducedMotion ? Duration.zero : _barDuration,
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppConstants.secondaryDark.withValues(alpha: topAlpha),
                  AppConstants.secondaryDark.withValues(alpha: bottomAlpha),
                ],
              ),
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.white.withValues(alpha: 0.10),
                            Colors.white.withValues(alpha: 0),
                            Colors.lightBlue.withValues(alpha: 0.06),
                          ],
                          stops: const [0, 0.45, 1],
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: topInset),
                  child: SizedBox(
                    height: _barHeight,
                    width: double.infinity,
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1200),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: isWide ? 40 : 20,
                          ),
                          child: Row(
                            children: [
                              _ScaleTap(
                                onTap: _scrollToTop,
                                semanticLabel: strings.backToTopLabel,
                                hoverScale: 1.04,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: SizedBox(
                                  height: 40,
                                  child: Center(
                                    child: Text(
                                      'JV',
                                      style: AppTheme.lexendRegular(
                                        20,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1.2,
                                        height: 1,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              if (isWide) ...[
                                const SizedBox(width: 24),
                                Expanded(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      for (final section in HomeSection.values)
                                        _NavLink(
                                          label: strings.sectionLabel(section),
                                          isActive: section == _activeSection,
                                          onTap: () =>
                                              _scrollToSection(section),
                                        ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 24),
                              ] else
                                const Spacer(),
                              _buildLanguageSwitch(),
                              if (!isWide) ...[
                                const SizedBox(width: 10),
                                _buildMenuButton(strings),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    return Material(
      type: MaterialType.transparency,
      child: AnimatedBuilder(
        animation: _entrance,
        child: bar,
        builder: (context, child) {
          final eased = reducedMotion
              ? 1.0
              : Curves.easeOutCubic.transform(_entrance.value);
          return Transform.translate(
            offset: Offset(0, -_entranceShift * (1 - eased)),
            child: child,
          );
        },
      ),
    );
  }

  Widget _buildLanguageSwitch() {
    final currentLanguage = ref.watch(languageProvider);
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    final duration =
        reducedMotion ? Duration.zero : const Duration(milliseconds: 160);

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: AnimatedAlign(
              alignment: currentLanguage == AppLanguage.fr
                  ? Alignment.centerLeft
                  : Alignment.centerRight,
              duration: duration,
              curve: Curves.easeOutCubic,
              child: Container(
                width: 36,
                height: 28,
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(9),
                ),
              ),
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final language in AppLanguage.values)
                _LanguageButton(
                  language: language,
                  isSelected: language == currentLanguage,
                  duration: duration,
                  onTap: () =>
                      ref.read(languageProvider.notifier).setLanguage(language),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMenuButton(AppStrings strings) {
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    final duration =
        reducedMotion ? Duration.zero : const Duration(milliseconds: 180);

    return _ScaleTap(
      onTap: () => _openMenu(strings),
      semanticLabel:
          _isMenuOpen ? strings.closeMenuLabel : strings.openMenuLabel,
      hoverScale: 1.05,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withValues(alpha: 0.05),
          border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
        ),
        child: Center(
          child: AnimatedRotation(
            turns: _isMenuOpen ? 0.25 : 0,
            duration: duration,
            curve: Curves.easeOutCubic,
            child: AnimatedSwitcher(
              duration: duration,
              child: Icon(
                _isMenuOpen ? Icons.close_rounded : Icons.menu_rounded,
                key: ValueKey(_isMenuOpen),
                color: Colors.white,
                size: 22,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavLink({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    final duration =
        reducedMotion ? Duration.zero : const Duration(milliseconds: 180);
    final isHighlighted = widget.isActive || _isHovered;

    return Semantics(
      button: true,
      selected: widget.isActive,
      label: widget.label,
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: SizedBox(
          height: 40,
          child: AnimatedContainer(
            duration: duration,
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              color: _isHovered
                  ? Colors.blue.withValues(alpha: 0.14)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: widget.onTap,
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      AnimatedDefaultTextStyle(
                        duration: duration,
                        curve: Curves.easeOutCubic,
                        style: AppTheme.lexendRegular(
                          14,
                          color: isHighlighted ? Colors.white : Colors.white70,
                          fontWeight: widget.isActive
                              ? FontWeight.w600
                              : FontWeight.w500,
                          height: 1,
                        ),
                        child: Text(widget.label),
                      ),
                      Positioned(
                        bottom: 4,
                        child: AnimatedContainer(
                          duration: reducedMotion
                              ? Duration.zero
                              : const Duration(milliseconds: 200),
                          curve: Curves.easeOutCubic,
                          width: widget.isActive ? 16 : 0,
                          height: 2,
                          decoration: BoxDecoration(
                            color: Colors.blue.shade300,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ScaleTap extends StatefulWidget {
  final VoidCallback onTap;
  final Widget child;
  final String semanticLabel;
  final double hoverScale;
  final ShapeBorder? shape;

  const _ScaleTap({
    required this.onTap,
    required this.child,
    required this.semanticLabel,
    this.hoverScale = 1,
    this.shape,
  });

  @override
  State<_ScaleTap> createState() => _ScaleTapState();
}

class _ScaleTapState extends State<_ScaleTap> {
  static const double _pressedScale = 0.94;

  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final scale =
        _isPressed ? _pressedScale : (_isHovered ? widget.hoverScale : 1.0);
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    final border = widget.shape ?? const CircleBorder();

    return Semantics(
      button: true,
      label: widget.semanticLabel,
      child: Tooltip(
        message: widget.semanticLabel,
        child: MouseRegion(
          onEnter: (_) => setState(() => _isHovered = true),
          onExit: (_) => setState(() => _isHovered = false),
          child: AnimatedScale(
            scale: scale,
            duration: reducedMotion
                ? Duration.zero
                : const Duration(milliseconds: 140),
            curve: Curves.easeOutCubic,
            child: Material(
              color: Colors.transparent,
              shape: border,
              child: InkWell(
                customBorder: border,
                onTap: widget.onTap,
                onHighlightChanged: (value) =>
                    setState(() => _isPressed = value),
                child: widget.child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuRoute extends PopupRoute<HomeSection> {
  final List<HomeSection> sections;
  final HomeSection activeSection;
  final AppStrings strings;
  @override
  final Duration transitionDuration;
  @override
  final Duration reverseTransitionDuration;

  _MenuRoute({
    required this.sections,
    required this.activeSection,
    required this.strings,
    required this.transitionDuration,
    required this.reverseTransitionDuration,
  });

  @override
  Color? get barrierColor => Colors.transparent;

  @override
  bool get barrierDismissible => true;

  @override
  String? get barrierLabel => strings.closeMenuLabel;

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return _MenuPanel(
      sections: sections,
      activeSection: activeSection,
      strings: strings,
    );
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    final curved = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(0, -0.045),
        end: Offset.zero,
      ).animate(curved),
      child: ScaleTransition(
        scale: Tween<double>(begin: 0.98, end: 1).animate(curved),
        child: child,
      ),
    );
  }
}

class _LanguageButton extends StatelessWidget {
  final AppLanguage language;
  final bool isSelected;
  final Duration duration;
  final VoidCallback onTap;

  const _LanguageButton({
    required this.language,
    required this.isSelected,
    required this.duration,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isSelected,
      label: language.label,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(9),
          child: SizedBox(
            width: 36,
            height: 28,
            child: Center(
              child: AnimatedDefaultTextStyle(
                duration: duration,
                curve: Curves.easeOutCubic,
                style: AppTheme.lexendRegular(
                  11,
                  color: isSelected ? Colors.white : Colors.white60,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  height: 1,
                ),
                child: Text(language.code.toUpperCase()),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuPanel extends StatefulWidget {
  final List<HomeSection> sections;
  final HomeSection activeSection;
  final AppStrings strings;

  const _MenuPanel({
    required this.sections,
    required this.activeSection,
    required this.strings,
  });

  @override
  State<_MenuPanel> createState() => _MenuPanelState();
}

class _MenuPanelState extends State<_MenuPanel>
    with SingleTickerProviderStateMixin {
  static const Duration _itemDuration = Duration(milliseconds: 200);
  static const Duration _stagger = Duration(milliseconds: 30);
  static const double _barHeight = 64;
  static const double _panelBlur = 24;
  static const double _barrierOpacity = 0.55;

  late final AnimationController _itemsController;
  late final int _totalMs;

  @override
  void initState() {
    super.initState();
    _totalMs = _itemDuration.inMilliseconds +
        _stagger.inMilliseconds * (widget.sections.length - 1);
    _itemsController = AnimationController(
      duration: Duration(milliseconds: _totalMs),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _itemsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top + _barHeight;

    return Stack(
      children: [
        Positioned(
          top: topInset,
          left: 0,
          right: 0,
          bottom: 0,
          child: IgnorePointer(
            child: ColoredBox(
              color: Colors.black.withValues(alpha: _barrierOpacity),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: topInset),
          child: Align(
            alignment: Alignment.topCenter,
            child: CallbackShortcuts(
              bindings: {
                const SingleActivator(LogicalKeyboardKey.escape): () =>
                    Navigator.of(context).pop(),
              },
              child: Focus(
                autofocus: true,
                child: SizedBox(
                  width: double.infinity,
                  child: DecoratedBox(
                    decoration: const BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x80000000),
                          blurRadius: 24,
                          offset: Offset(0, 12),
                        ),
                      ],
                    ),
                    child: ClipRect(
                      child: BackdropFilter(
                        filter: ImageFilter.blur(
                          sigmaX: _panelBlur,
                          sigmaY: _panelBlur,
                        ),
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                AppConstants.secondaryDark
                                    .withValues(alpha: 0.80),
                                AppConstants.secondaryDark
                                    .withValues(alpha: 0.64),
                              ],
                            ),
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildHeader(),
                                  const SizedBox(height: 4),
                                  for (final (index, section)
                                      in widget.sections.indexed)
                                    _buildItem(index, section),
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
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return SizedBox(
      height: 44,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Text(
            widget.strings.navHeader,
            style: AppTheme.lexendRegular(
              11,
              color: Colors.grey.shade500,
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
              height: 1,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildItem(int index, HomeSection section) {
    final item = _MenuItem(
      index: index + 1,
      label: widget.strings.sectionLabel(section),
      isActive: section == widget.activeSection,
      onTap: () => Navigator.of(context).pop(section),
    );
    if (MediaQuery.disableAnimationsOf(context)) return item;

    final start = (_stagger.inMilliseconds * index) / _totalMs;
    final end =
        ((_stagger.inMilliseconds * index + _itemDuration.inMilliseconds) /
                _totalMs)
            .clamp(0.0, 1.0);

    return AnimatedBuilder(
      animation: _itemsController,
      child: item,
      builder: (context, child) {
        final progress =
            ((_itemsController.value - start) / (end - start)).clamp(0.0, 1.0);
        final eased = Curves.easeOutCubic.transform(progress);
        return Opacity(
          opacity: eased,
          child: Transform.translate(
            offset: Offset(0, 10 * (1 - eased)),
            child: child,
          ),
        );
      },
    );
  }
}

class _MenuItem extends StatefulWidget {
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
  State<_MenuItem> createState() => _MenuItemState();
}

class _MenuItemState extends State<_MenuItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    final duration =
        reducedMotion ? Duration.zero : const Duration(milliseconds: 180);

    return Semantics(
      button: true,
      selected: widget.isActive,
      label: widget.label,
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(16),
            child: AnimatedContainer(
              duration: duration,
              curve: Curves.easeOutCubic,
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: widget.isActive
                    ? Colors.blue.withValues(alpha: 0.14)
                    : _isHovered
                        ? Colors.white.withValues(alpha: 0.05)
                        : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: duration,
                    width: 3,
                    height: widget.isActive ? 24 : 0,
                    decoration: BoxDecoration(
                      color: Colors.blue.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 28,
                    child: Text(
                      widget.index.toString().padLeft(2, '0'),
                      style: AppTheme.lexendRegular(
                        11,
                        color: widget.isActive
                            ? Colors.blue.shade200
                            : Colors.grey,
                        height: 1,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      widget.label,
                      style: AppTheme.lexendRegular(
                        16,
                        color: widget.isActive
                            ? Colors.blue.shade200
                            : (_isHovered ? Colors.white : Colors.white70),
                        fontWeight:
                            widget.isActive ? FontWeight.bold : FontWeight.w500,
                        height: 1,
                      ),
                    ),
                  ),
                  if (widget.isActive)
                    Icon(Icons.circle, size: 8, color: Colors.blue.shade300),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
