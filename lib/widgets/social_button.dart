import 'package:material_ui/material_ui.dart';
import 'package:myportfolio/constants/app_constants.dart';
import 'package:myportfolio/services/url_launcher_service.dart';

/// Bouton réseau du héros : icône seule, bord fin, survol laiton.
class SocialButton extends StatefulWidget {
  final Widget icon;
  final String label;
  final String url;

  const SocialButton({
    super.key,
    required this.icon,
    required this.label,
    required this.url,
  });

  @override
  State<SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<SocialButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final color = _isHovered ? AppConstants.brass : AppConstants.sage;

    return Tooltip(
      message: widget.label,
      child: Semantics(
        button: true,
        label: widget.label,
        child: MouseRegion(
          onEnter: (_) => setState(() => _isHovered = true),
          onExit: (_) => setState(() => _isHovered = false),
          child: Material(
            color: AppConstants.ink,
            shape: CircleBorder(
              side: BorderSide(color: color.withValues(alpha: 0.55)),
            ),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => UrlLauncherService.launchURL(widget.url),
              child: SizedBox(
                width: 44,
                height: 44,
                child: Center(
                  child: IconTheme(
                    data: IconThemeData(size: 17, color: color),
                    child: widget.icon,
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
