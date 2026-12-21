import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:myportfolio/constants/app_constants.dart';
import 'package:myportfolio/l10n/app_strings.dart';
import 'package:myportfolio/l10n/language.dart';
import 'package:myportfolio/utils/app_theme.dart';
import 'package:myportfolio/widgets/cv_download_button.dart';
import 'package:myportfolio/widgets/social_button.dart';

class HeaderSection extends ConsumerStatefulWidget {
  const HeaderSection({super.key});

  @override
  ConsumerState<HeaderSection> createState() => _HeaderSectionState();
}

class _HeaderSectionState extends ConsumerState<HeaderSection>
    with SingleTickerProviderStateMixin {
  static const double _compactBreakpoint = 900;
  static const double _portraitRatio = 1.15;
  static const Duration _entranceDuration = Duration(milliseconds: 700);
  static const double _entranceShift = 12;

  late final AnimationController _entrance;

  @override
  void initState() {
    super.initState();
    _entrance = AnimationController(
      duration: _entranceDuration,
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _entrance.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = ref.watch(stringsProvider);
    final size = MediaQuery.sizeOf(context);
    final isCompact = size.width < _compactBreakpoint;

    return Container(
      constraints: BoxConstraints(minHeight: size.height),
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppConstants.primaryDark,
            AppConstants.secondaryDark,
            Colors.blue.shade900.withValues(alpha: 0.2),
          ],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                isCompact ? 20 : 40,
                isCompact ? 96 : 120,
                isCompact ? 20 : 40,
                isCompact ? 48 : 56,
              ),
              child: isCompact
                  ? _buildCompact(strings)
                  : _buildWide(strings),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWide(AppStrings strings) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final portraitWidth =
            (constraints.maxWidth * 0.33).clamp(260.0, 380.0);
        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(flex: 3, child: _buildText(strings, isCompact: false)),
            const SizedBox(width: 48),
            Container(
              width: 1,
              height: portraitWidth * _portraitRatio,
              color: Colors.blue.withValues(alpha: 0.4),
            ),
            const SizedBox(width: 48),
            Expanded(
              flex: 2,
              child: Center(
                child: _reveal(
                  start: 0.18,
                  child: _buildPortrait(portraitWidth, strings),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCompact(AppStrings strings) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildText(strings, isCompact: true),
        const SizedBox(height: 40),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = (constraints.maxWidth * 0.85).clamp(220.0, 320.0);
            return Center(
              child: _reveal(
                start: 0.18,
                child: _buildPortrait(width, strings),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildText(AppStrings strings, {required bool isCompact}) {
    final nameParts = AppConstants.heroName.split(' ');
    final firstName = nameParts.first;
    final lastName = nameParts.skip(1).join(' ');
    final nameSize = isCompact ? 52.0 : 92.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _reveal(
          start: 0,
          child: Text(
            strings.heroGreeting,
            style: AppTheme.lexendRegular(
              isCompact ? 14 : 15,
              color: Colors.blue.shade300,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.6,
            ),
          ),
        ),
        const SizedBox(height: 18),
        _reveal(
          start: 0.08,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(firstName, style: _nameStyle(nameSize)),
              Text(lastName, style: _nameStyle(nameSize)),
            ],
          ),
        ),
        const SizedBox(height: 28),
        _reveal(
          start: 0.22,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                strings.heroRole,
                style: AppTheme.lexendRegular(
                  isCompact ? 20 : 24,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                strings.heroSpecialties,
                style: AppTheme.lexendRegular(
                  isCompact ? 16 : 18,
                  color: Colors.grey.shade300,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 26),
        _reveal(
          start: 0.32,
          child: Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 18,
                color: Colors.blue.shade300,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  AppConstants.location,
                  style: AppTheme.lexendRegular(
                    isCompact ? 14 : 15,
                    color: Colors.grey.shade300,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 36),
        _reveal(start: 0.4, child: _buildActionButtons()),
      ],
    );
  }

  TextStyle _nameStyle(double size) => AppTheme.lexendRegular(
        size,
        color: Colors.white,
        fontWeight: FontWeight.bold,
        letterSpacing: size * -0.027,
        height: 0.95,
      );

  Widget _buildActionButtons() {
    return const Wrap(
      spacing: 10,
      runSpacing: 10,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        CVDownloadButton(),
        SocialButton(
          icon: FaIcon(FontAwesomeIcons.github),
          label: 'GitHub',
          url: AppConstants.githubUrl,
        ),
        SocialButton(
          icon: FaIcon(FontAwesomeIcons.linkedin),
          label: 'LinkedIn',
          url: AppConstants.linkedinUrl,
        ),
        SocialButton(
          icon: FaIcon(FontAwesomeIcons.facebook),
          label: 'Facebook',
          url: AppConstants.facebookUrl,
        ),
        SocialButton(
          icon: FaIcon(FontAwesomeIcons.xTwitter),
          label: 'Twitter',
          url: AppConstants.twitterUrl,
        ),
      ],
    );
  }

  Widget _buildPortrait(double width, AppStrings strings) {
    final height = width * _portraitRatio;
    const frame = 10.0;
    const outerRadius = 24.0;
    const innerRadius = 15.0;

    return Semantics(
      image: true,
      label: strings.heroPhotoAlt,
      child: Container(
        padding: const EdgeInsets.all(frame),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular((width + frame * 2) / 2),
            topRight: Radius.circular((width + frame * 2) / 2),
            bottomLeft: const Radius.circular(outerRadius),
            bottomRight: const Radius.circular(outerRadius),
          ),
          border: Border.all(
            color: Colors.blue.withValues(alpha: 0.55),
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(width / 2),
            topRight: Radius.circular(width / 2),
            bottomLeft: const Radius.circular(innerRadius),
            bottomRight: const Radius.circular(innerRadius),
          ),
          child: Image.asset(
            'assets/mypfp.webp',
            width: width,
            height: height,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  /// Entrée unique au chargement : chaque bloc apparaît en fondu et remonte
  /// de [_entranceShift] pixels. Aucun mouvement si les animations sont
  /// désactivées sur l'appareil.
  Widget _reveal({required double start, required Widget child}) {
    if (MediaQuery.disableAnimationsOf(context)) return child;

    return AnimatedBuilder(
      animation: _entrance,
      child: child,
      builder: (context, child) {
        final progress =
            ((_entrance.value - start) / (1 - start)).clamp(0.0, 1.0);
        final eased = Curves.easeOutCubic.transform(progress);
        return Opacity(
          opacity: eased,
          child: Transform.translate(
            offset: Offset(0, _entranceShift * (1 - eased)),
            child: child,
          ),
        );
      },
    );
  }
}
