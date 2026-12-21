import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myportfolio/constants/app_constants.dart';
import 'package:myportfolio/l10n/language.dart';
import 'package:myportfolio/services/cv_download_service.dart';
import 'package:myportfolio/utils/app_theme.dart';

class CVDownloadButton extends ConsumerStatefulWidget {
  final VoidCallback? onError;

  const CVDownloadButton({
    super.key,
    this.onError,
  });

  @override
  ConsumerState<CVDownloadButton> createState() => _CVDownloadButtonState();
}

class _CVDownloadButtonState extends ConsumerState<CVDownloadButton> {
  bool _isLoading = false;
  bool _isHovered = false;

  Future<void> _downloadCV() async {
    if (!CVDownloadService.isCVAvailable(AppConstants.cvUrl)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(ref.read(stringsProvider).cvUnavailable),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    final success = await CVDownloadService.downloadCV(AppConstants.cvUrl);

    if (!mounted) return;

    setState(() => _isLoading = false);

    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(ref.read(stringsProvider).cvError),
          backgroundColor: Colors.red,
        ),
      );
      widget.onError?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isCVAvailable = CVDownloadService.isCVAvailable(AppConstants.cvUrl);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: _isHovered
              ? Color.lerp(AppConstants.brass, AppConstants.cream, 0.25)
              : AppConstants.brass,
          borderRadius: BorderRadius.circular(30),
        ),
        child: ElevatedButton.icon(
          onPressed: isCVAvailable && !_isLoading ? _downloadCV : null,
          icon: _isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(AppConstants.ink),
                  ),
                )
              : const Icon(
                  Icons.download_rounded,
                  size: 20,
                  color: AppConstants.ink,
                ),
          label: Text(
            ref.watch(stringsProvider).cvButton,
            style: AppTheme.lexendRegular(
              13,
              color: AppConstants.ink,
              fontWeight: FontWeight.w600,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            foregroundColor: AppConstants.ink,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape: const StadiumBorder(),
            elevation: 0,
          ),
        ),
      ),
    );
  }
}
