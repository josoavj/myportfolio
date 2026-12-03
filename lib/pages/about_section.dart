import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myportfolio/l10n/app_strings.dart';
import 'package:myportfolio/l10n/language.dart';
import 'package:myportfolio/services/github_provider.dart';
import 'package:myportfolio/utils/app_theme.dart';
import 'package:myportfolio/widgets/section_title.dart';
import 'package:myportfolio/widgets/responsive_layout.dart';

class AboutSection extends ConsumerWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final strings = ref.watch(stringsProvider);
    final githubStatsAsync = ref.watch(githubStatsProvider);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 40,
        vertical: 100,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              SectionTitle(title: strings.aboutTitle),
              const SizedBox(height: 60),
              // Texte de présentation en largeur
              _buildProfileText(isMobile, strings),
              const SizedBox(height: 60),
              // Dashboard de métriques horizontal
              _buildAchievementDashboard(isMobile, githubStatsAsync, strings),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileText(bool isMobile, AppStrings strings) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 0 : 40),
      child: Column(
        children: [
          Text(
            strings.aboutProfile,
            style: AppTheme.bodyLarge().copyWith(height: 1.8, fontSize: 18),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementDashboard(
      bool isMobile, AsyncValue githubStatsAsync, AppStrings strings) {
    return githubStatsAsync.when(
      data: (stats) {
        const int rank = 9;
        final totalCommits = stats.totalContributions;
        final publicRepos = stats.publicRepos;

        return LayoutBuilder(
          builder: (context, constraints) {
            final double cardWidth = isMobile
                ? constraints.maxWidth
                : (constraints.maxWidth - 40) / 3;

            return Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: [
                _buildMetricCard(
                  icon: Icons.workspace_premium_rounded,
                  value: 'Top $rank',
                  label: strings.aboutRankLabel,
                  description: strings.aboutRankDescription,
                  color: Colors.amber,
                  width: cardWidth,
                ),
                _buildMetricCard(
                  icon: Icons.folder_special_rounded,
                  value: '$publicRepos',
                  label: strings.aboutReposLabel,
                  description: strings.aboutReposDescription,
                  color: Colors.blue,
                  width: cardWidth,
                ),
                _buildMetricCard(
                  icon: Icons.stacked_line_chart_rounded,
                  value: '$totalCommits',
                  label: strings.aboutCommitsLabel,
                  description: strings.aboutCommitsDescription,
                  color: const Color(0xFF25D366),
                  width: cardWidth,
                ),
              ],
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Text(strings.githubStatsError),
    );
  }

  Widget _buildMetricCard({
    required IconData icon,
    required String value,
    required String label,
    required String description,
    required Color color,
    required double width,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          width: width,
          padding: const EdgeInsets.all(25),
          decoration: AppTheme.glassDecoration(
            color: color,
            opacity: 0.1,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: 32),
              const SizedBox(height: 15),
              Text(
                value,
                style: AppTheme.titleSmall(color: color),
              ),
              const SizedBox(height: 5),
              Text(
                label,
                style: AppTheme.label(color: Colors.white),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                description,
                style: AppTheme.caption(color: Colors.grey.shade400),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
