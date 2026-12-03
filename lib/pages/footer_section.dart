import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myportfolio/constants/app_constants.dart';
import 'package:myportfolio/l10n/language.dart';
import 'package:myportfolio/utils/app_theme.dart';

class FooterSection extends ConsumerWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = ref.watch(stringsProvider);

    return Container(
      padding: const EdgeInsets.all(30),
      color: AppConstants.primaryDark,
      child: Column(
        children: [
          Text(
            strings.footerCopyright,
            style: AppTheme.caption(),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Text(
            strings.footerBuiltWith,
            style: AppTheme.labelSmall(),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
