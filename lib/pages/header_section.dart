import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:myportfolio/constants/app_constants.dart';
import 'package:myportfolio/l10n/language.dart';
import 'package:myportfolio/utils/app_theme.dart';
import 'package:myportfolio/widgets/social_button.dart';
import 'package:myportfolio/widgets/cv_download_button.dart';
import 'package:myportfolio/widgets/responsive_layout.dart';

class HeaderSection extends ConsumerStatefulWidget {
  const HeaderSection({super.key});

  @override
  ConsumerState<HeaderSection> createState() => _HeaderSectionState();
}

class _HeaderSectionState extends ConsumerState<HeaderSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;
  late Animation<double> _haloOpacity;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);
    _glowAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );
    _haloOpacity = Tween<double>(begin: 0.5, end: 1.0).animate(_glowAnimation);
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = ResponsiveLayout.isMobile(context);

    return Container(
      height: size.height,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppConstants.primaryDark,
            const Color(0xFF161B22),
            Colors.blue.shade900.withValues(alpha: 0.2),
          ],
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 40),
            child: ResponsiveLayout(
              mobile: _buildMobileLayout(context),
              desktop: _buildDesktopLayout(context),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildAvatar(isMobile: true),
        const SizedBox(height: 30),
        _buildHeaderText(isMobile: true),
        const SizedBox(height: 40),
        _buildActionButtons(),
      ],
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          flex: 3,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeaderText(isMobile: false),
              const SizedBox(height: 40),
              _buildActionButtons(),
            ],
          ),
        ),
        const SizedBox(width: 40),
        Expanded(
          flex: 2,
          child: Center(child: _buildAvatar(isMobile: false)),
        ),
      ],
    );
  }

  Widget _buildAvatar({required bool isMobile}) {
    final avatarSize = isMobile ? 180.0 : 350.0;
    return SizedBox(
      width: avatarSize,
      height: avatarSize,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Halo : l'alpha de l'ombre s'anime directement. Une couche
          // d'opacité autour d'une ombre floue fait échouer la validation
          // d'Impeller sur Linux (SetInheritedOpacity sur un contenu qui ne
          // l'accepte pas).
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _haloOpacity,
              builder: (context, child) => DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withValues(
                        alpha: 0.4 * _haloOpacity.value,
                      ),
                      blurRadius: 40,
                      spreadRadius: 18,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.blue.withValues(alpha: 0.5),
                  width: 4,
                ),
              ),
              child: const CircleAvatar(
                backgroundColor: AppConstants.secondaryDark,
                backgroundImage: AssetImage('assets/mypfp.webp'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderText({required bool isMobile}) {
    return Column(
      crossAxisAlignment:
          isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(
          ref.watch(stringsProvider).heroGreeting,
          style: AppTheme.lexendRegular(
            isMobile ? 18 : 24,
            color: Colors.blue.shade300,
            fontWeight: FontWeight.w500,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          AppConstants.heroName,
          style: isMobile
              ? AppTheme.titleLargeMobile()
              : AppTheme.titleLarge(size: 60),
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
        ),
        const SizedBox(height: 15),
        Text(
          AppConstants.heroTitle,
          style: isMobile
              ? AppTheme.subtitleMobile()
              : AppTheme.subtitle(color: Colors.grey.shade300)
                  .copyWith(fontSize: 22),
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment:
              isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
          children: [
            Icon(Icons.location_on,
                color: Colors.blue.shade300, size: isMobile ? 18 : 22),
            const SizedBox(width: 8),
            Text(
              AppConstants.location,
              style: isMobile
                  ? AppTheme.subtitleSmallMobile()
                  : AppTheme.subtitleSmall().copyWith(fontSize: 16),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    final isMobile = ResponsiveLayout.isMobile(context);
    return Wrap(
      spacing: 15,
      runSpacing: 15,
      alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
      children: const [
        CVDownloadButton(),
        SocialButton(
          icon: FaIcon(FontAwesomeIcons.github, size: 15),
          label: 'GitHub',
          url: AppConstants.githubUrl,
        ),
        SocialButton(
          icon: FaIcon(FontAwesomeIcons.linkedin, size: 15),
          label: 'LinkedIn',
          url: AppConstants.linkedinUrl,
        ),
        SocialButton(
          icon: FaIcon(FontAwesomeIcons.facebook, size: 15),
          label: 'Facebook',
          url: AppConstants.facebookUrl,
        ),
        SocialButton(
          icon: FaIcon(FontAwesomeIcons.xTwitter, size: 15),
          label: 'Twitter',
          url: AppConstants.twitterUrl,
        ),
      ],
    );
  }
}
