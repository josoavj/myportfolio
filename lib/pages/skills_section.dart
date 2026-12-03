import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myportfolio/constants/app_data.dart';
import 'package:myportfolio/l10n/app_strings.dart';
import 'package:myportfolio/l10n/language.dart';
import 'package:myportfolio/models/skill.dart';
import 'package:myportfolio/utils/app_theme.dart';
import 'package:myportfolio/widgets/section_title.dart';
import 'package:myportfolio/widgets/stat_card.dart';
import 'package:myportfolio/widgets/github_stats_widget.dart';
import 'package:myportfolio/widgets/tech_badge.dart';
import 'package:myportfolio/widgets/responsive_layout.dart';

class SkillsSection extends ConsumerStatefulWidget {
  const SkillsSection({super.key});

  @override
  ConsumerState<SkillsSection> createState() => _SkillsSectionState();
}

class _SkillsSectionState extends ConsumerState<SkillsSection> {
  @override
  Widget build(BuildContext context) {
    final strings = ref.watch(stringsProvider);
    final skillsByCategory =
        AppData.of(ref.watch(languageProvider)).skillsByCategory;
    final isMobile = ResponsiveLayout.isMobile(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 40,
        vertical: 100,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              SectionTitle(title: strings.skillsTitle),
              const SizedBox(height: 80),
              _buildSkillGrid(isMobile, skillsByCategory),
              const SizedBox(height: 100),
              _buildStatsSection(strings),
              const SizedBox(height: 100),
              _buildGitHubSection(strings),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSkillGrid(
      bool isMobile, Map<String, List<Skill>> skillsByCategory) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = isMobile ? 1 : (constraints.maxWidth > 1000 ? 3 : 2);
        final cardWidth =
            (constraints.maxWidth - (50 * (columns - 1))) / columns;

        return Wrap(
          spacing: 50,
          runSpacing: 40,
          alignment: WrapAlignment.center,
          children: skillsByCategory.entries.map((entry) {
            return SizedBox(
              width: cardWidth,
              child: _buildSkillCategoryCard(entry.key, entry.value),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildSkillCategoryCard(String category, List<Skill> skills) {
    return RepaintBoundary(
      child: Container(
        padding: const EdgeInsets.all(30),
        decoration: AppTheme.glassDecoration(
          color: Colors.blueGrey,
          opacity: 0.08,
          showShadow: false,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              category,
              style: AppTheme.titleSmall(color: Colors.blue.shade300),
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: skills
                  .map((skill) =>
                      TechBadge(name: skill.name, color: skill.color))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsSection(AppStrings strings) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 700;
        final cardWidth =
            isMobile ? constraints.maxWidth : (constraints.maxWidth - 40) / 3;

        return Wrap(
          spacing: 20,
          runSpacing: 20,
          alignment: WrapAlignment.center,
          children: [
            StatCard(
              icon: Icons.rocket_launch_outlined,
              title: '5+',
              subtitle: strings.skillsStatProjects,
              color: Colors.blue,
              width: cardWidth,
            ),
            StatCard(
              icon: Icons.code,
              title: '3+',
              subtitle: strings.skillsStatYears,
              color: Colors.green,
              width: cardWidth,
            ),
            StatCard(
              icon: Icons.hub_outlined,
              title: 'APEXNova Labs',
              subtitle: strings.skillsStatSideProject,
              color: Colors.purple,
              width: cardWidth,
            ),
          ],
        );
      },
    );
  }

  Widget _buildGitHubSection(AppStrings strings) {
    return Column(
      children: [
        Text(
          strings.skillsGithubTitle,
          style: AppTheme.titleMedium(),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 15),
        Text(
          strings.skillsGithubSubtitle,
          style: AppTheme.subtitleSmall(),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 50),
        const GitHubStatsWidget(),
      ],
    );
  }
}
