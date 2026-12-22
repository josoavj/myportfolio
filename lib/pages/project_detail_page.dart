import 'dart:ui' show PointerDeviceKind;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myportfolio/constants/app_data.dart';
import 'package:myportfolio/l10n/app_strings.dart';
import 'package:myportfolio/l10n/language.dart';
import 'package:myportfolio/models/project.dart';
import 'package:myportfolio/services/github_provider.dart';
import 'package:myportfolio/services/url_launcher_service.dart';
import 'package:myportfolio/utils/app_theme.dart';
import 'package:myportfolio/utils/category_style.dart';
import 'package:myportfolio/utils/language_colors.dart';
import 'package:myportfolio/utils/project_navigation.dart';

const Color _background = Color(0xFF0D1117);
const Color _line = Color(0x14FFFFFF);
const Color _lineSoft = Color(0x0DFFFFFF);
const Color _mutedText = Color(0xFF8B949E);
const Color _bodyText = Color(0xFFB8C4CE);
const Color _taglineText = Color(0xFFA9B4BE);
const Color _chipBackground = Color(0x0EFFFFFF);
const Color _chipText = Color(0xFFC9D1D9);
const Color _ghostBorder = Color(0x24FFFFFF);

const double _pageMaxWidth = 1120;
const double _wideBreakpoint = 900;
const double _sideColumnWidth = 280;
const double _columnGap = 72;
const double _heroMaxWidth = 800;
const double _textMaxWidth = 640;
const double _sectionGap = 46;

Color get _accentText => Colors.blue.shade300;

class ProjectDetailPage extends ConsumerWidget {
  final Project project;

  const ProjectDetailPage({
    super.key,
    required this.project,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = ref.watch(stringsProvider);
    final isWide = MediaQuery.sizeOf(context).width >= _wideBreakpoint;

    final mainColumn = _MainColumn(
      project: project,
      isSmall: !isWide,
      strings: strings,
    );
    final sideColumn = _SideColumn(project: project, isWide: isWide);

    return Scaffold(
      backgroundColor: _background,
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _pageMaxWidth),
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                isWide ? 40 : 20,
                isWide ? 44 : 28,
                isWide ? 40 : 20,
                100,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _BackLink(),
                  const SizedBox(height: 28),
                  _Hero(project: project, isWide: isWide, strings: strings),
                  SizedBox(height: isWide ? 58 : 38),
                  const Divider(height: 1, thickness: 1, color: _line),
                  SizedBox(height: isWide ? 46 : 32),
                  if (isWide)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: mainColumn),
                        const SizedBox(width: _columnGap),
                        SizedBox(width: _sideColumnWidth, child: sideColumn),
                      ],
                    )
                  else ...[
                    mainColumn,
                    const SizedBox(height: 44),
                    sideColumn,
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BackLink extends ConsumerWidget {
  const _BackLink();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = ref.watch(stringsProvider);
    return Align(
      alignment: Alignment.centerLeft,
      child: InkWell(
        onTap: () => Navigator.pop(context),
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.arrow_back, size: 15, color: _mutedText),
              const SizedBox(width: 10),
              Text(
                strings.detailBackToProjects,
                style: AppTheme.lexendRegular(13, color: _mutedText),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  final Project project;
  final bool isWide;
  final AppStrings strings;

  const _Hero({
    required this.project,
    required this.isWide,
    required this.strings,
  });

  @override
  Widget build(BuildContext context) {
    final p = project;
    final meta = <Widget>[
      Text(
        strings.categoryLabel(p.category).toUpperCase(),
        style: AppTheme.lexendRegular(
          11,
          color: categoryColor(p.category),
          fontWeight: FontWeight.w600,
          letterSpacing: 1.6,
        ),
      ),
      if (p.status.isNotEmpty) _StatusMeta(status: p.status),
      if (p.stars > 0)
        _StarsMeta(label: '${p.stars} ${p.stars > 1 ? 'stars' : 'star'}'),
    ];

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _heroMaxWidth),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              for (var i = 0; i < meta.length; i++) ...[
                if (i > 0) const _MetaDot(),
                meta[i],
              ],
            ],
          ),
          const SizedBox(height: 16),
          Text(
            p.name,
            style: AppTheme.lexendRegular(
              isWide ? 52 : 34,
              color: Colors.white,
              fontWeight: FontWeight.bold,
              letterSpacing: isWide ? -1.2 : -0.6,
              height: 1.1,
            ),
          ),
          if (p.tagline.isNotEmpty || p.description.isNotEmpty) ...[
            const SizedBox(height: 16),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _textMaxWidth),
              child: Text(
                p.tagline.isNotEmpty ? p.tagline : p.description,
                style: AppTheme.lexendRegular(
                  isWide ? 18 : 16,
                  color: _taglineText,
                  height: 1.6,
                ),
              ),
            ),
          ],
          const SizedBox(height: 30),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _ActionButton(
                label: strings.detailSourceCode,
                icon: Icons.code,
                url: p.url,
                isPrimary: true,
                isSmall: !isWide,
              ),
              if (p.demoUrl != null)
                _ActionButton(
                  label: strings.detailDemo,
                  icon: Icons.play_arrow_rounded,
                  url: p.demoUrl!,
                  isSmall: !isWide,
                ),
              if (p.pageUrl != null)
                _ActionButton(
                  label: strings.detailWebsite,
                  icon: Icons.open_in_new,
                  url: p.pageUrl!,
                  isSmall: !isWide,
                ),
              if (p.docsUrl != null)
                _ActionButton(
                  label: strings.detailDocs,
                  icon: Icons.menu_book_outlined,
                  url: p.docsUrl!,
                  isSmall: !isWide,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetaDot extends StatelessWidget {
  const _MetaDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 3,
      height: 3,
      decoration: const BoxDecoration(
        color: _mutedText,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _StatusMeta extends StatelessWidget {
  final String status;

  const _StatusMeta({required this.status});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 6,
          height: 6,
          decoration: const BoxDecoration(
            color: Colors.amber,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 7),
        Text(
          status.toUpperCase(),
          style: AppTheme.lexendRegular(
            11,
            color: Colors.amber,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.6,
          ),
        ),
      ],
    );
  }
}

class _StarsMeta extends StatelessWidget {
  final String label;

  const _StarsMeta({required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.star_rounded, size: 13, color: Colors.amber),
        const SizedBox(width: 6),
        Text(
          label.toUpperCase(),
          style: AppTheme.lexendRegular(
            11,
            color: _mutedText,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.6,
          ),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final String url;
  final bool isPrimary;
  final bool isSmall;

  const _ActionButton({
    required this.label,
    required this.icon,
    required this.url,
    this.isPrimary = false,
    this.isSmall = false,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: InkWell(
        onTap: () => UrlLauncherService.launchURL(url),
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isSmall ? 16 : 26,
            vertical: isSmall ? 12 : 14,
          ),
          decoration: BoxDecoration(
            color: isPrimary ? Colors.blue : null,
            borderRadius: BorderRadius.circular(10),
            border: isPrimary ? null : Border.all(color: _ghostBorder),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: Colors.white),
              const SizedBox(width: 10),
              Text(
                label,
                style: AppTheme.lexendRegular(
                  isSmall ? 13 : 14,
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

class _SectionData {
  final String title;
  final Widget child;

  const _SectionData(this.title, this.child);
}

class _MainColumn extends StatelessWidget {
  final Project project;
  final bool isSmall;
  final AppStrings strings;

  const _MainColumn({
    required this.project,
    required this.isSmall,
    required this.strings,
  });

  @override
  Widget build(BuildContext context) {
    final p = project;
    final hasCaseStudy = p.problem.isNotEmpty || p.solution.isNotEmpty;
    final sections = <_SectionData>[
      if (p.problem.isNotEmpty)
        _SectionData(strings.detailContext, _Paragraph(p.problem)),
      if (p.solution.isNotEmpty)
        _SectionData(strings.detailSolution, _Paragraph(p.solution)),
      if (p.architecture.isNotEmpty || p.architectureItems.isNotEmpty)
        _SectionData(
          strings.detailArchitecture,
          _ArchitectureList(
            intro: p.architecture,
            items: p.architectureItems,
          ),
        ),
      if (!hasCaseStudy && p.detailedDescription.isNotEmpty)
        _SectionData(strings.detailAbout, _Paragraph(p.detailedDescription)),
      if (p.features.isNotEmpty)
        _SectionData(strings.detailFeatures, _FeatureGrid(items: p.features)),
      if (p.challenges.isNotEmpty)
        _SectionData(
          strings.detailChallenges,
          _ChallengeList(challenges: p.challenges, isSmall: isSmall),
        ),
      if (p.results.isNotEmpty)
        _SectionData(
          strings.detailFigures,
          _Metrics(metrics: p.results, isSmall: isSmall),
        ),
      if (p.roadmap.isNotEmpty)
        _SectionData(strings.detailRoadmap, _BulletList(items: p.roadmap)),
      if (p.learnings.isNotEmpty)
        _SectionData(strings.detailLearnings, _BulletList(items: p.learnings)),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (p.screenshots.isNotEmpty) ...[
          _ScreenshotStrip(paths: p.screenshots, isSmall: isSmall),
          const SizedBox(height: _sectionGap),
        ],
        for (var i = 0; i < sections.length; i++)
          _DetailSection(
            number: i + 1,
            title: sections[i].title,
            isLast: i == sections.length - 1,
            child: sections[i].child,
          ),
      ],
    );
  }
}

class _DetailSection extends StatelessWidget {
  final int number;
  final String title;
  final bool isLast;
  final Widget child;

  const _DetailSection({
    required this.number,
    required this.title,
    required this.isLast,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : _sectionGap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                number.toString().padLeft(2, '0'),
                style: AppTheme.lexendRegular(
                  12,
                  color: _accentText,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  title,
                  style: AppTheme.lexendRegular(
                    22,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.2,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          child,
        ],
      ),
    );
  }
}

class _Paragraph extends StatelessWidget {
  final String text;

  const _Paragraph(this.text);

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _textMaxWidth),
      child: Text(
        text,
        style: AppTheme.lexendRegular(15, color: _bodyText, height: 1.75),
      ),
    );
  }
}

/// Architecture en lignes numérotées séparées par des filets, sans cadre.
class _ArchitectureList extends StatelessWidget {
  final String intro;
  final List<ArchitectureItem> items;

  const _ArchitectureList({required this.intro, required this.items});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 640;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (intro.isNotEmpty) ...[
              _Paragraph(intro),
              const SizedBox(height: 20),
            ],
            for (var i = 0; i < items.length; i++)
              _ArchitectureRow(
                index: i + 1,
                item: items[i],
                isWide: isWide,
              ),
            if (items.isNotEmpty)
              const Divider(height: 1, thickness: 1, color: _lineSoft),
          ],
        );
      },
    );
  }
}

class _ArchitectureRow extends StatelessWidget {
  final int index;
  final ArchitectureItem item;
  final bool isWide;

  const _ArchitectureRow({
    required this.index,
    required this.item,
    required this.isWide,
  });

  @override
  Widget build(BuildContext context) {
    final number = Text(
      index.toString().padLeft(2, '0'),
      style: AppTheme.lexendRegular(
        12,
        color: _accentText,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.5,
      ),
    );
    final label = Text(
      item.label,
      style: AppTheme.lexendRegular(
        15,
        color: Colors.white,
        fontWeight: FontWeight.bold,
        height: 1.4,
      ),
    );
    final detail = Text(
      item.detail,
      style: AppTheme.lexendRegular(14, color: _bodyText, height: 1.6),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(height: 1, thickness: 1, color: _lineSoft),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: isWide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(width: 40, child: number),
                    SizedBox(width: 220, child: label),
                    Expanded(child: detail),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        number,
                        const SizedBox(width: 12),
                        Expanded(child: label),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Padding(
                      padding: const EdgeInsets.only(left: 28),
                      child: detail,
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}

class _FeatureGrid extends StatelessWidget {
  final List<String> items;

  const _FeatureGrid({required this.items});

  static const double _itemGap = 28;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 700 ? 2 : 1;
        final itemWidth =
            (constraints.maxWidth - _itemGap * (columns - 1)) / columns;
        return Wrap(
          spacing: _itemGap,
          children: [
            for (final item in items)
              SizedBox(
                width: itemWidth,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 3),
                        child: Icon(Icons.check, size: 15, color: _accentText),
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: Text(
                          item,
                          style: AppTheme.lexendRegular(
                            14,
                            color: _bodyText,
                            height: 1.55,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _ChallengeList extends StatelessWidget {
  final List<ProjectChallenge> challenges;
  final bool isSmall;

  const _ChallengeList({required this.challenges, required this.isSmall});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < challenges.length; i++)
          _ChallengeRow(
            challenge: challenges[i],
            isFirst: i == 0,
            isSmall: isSmall,
          ),
      ],
    );
  }
}

class _ChallengeRow extends StatelessWidget {
  final ProjectChallenge challenge;
  final bool isFirst;
  final bool isSmall;

  const _ChallengeRow({
    required this.challenge,
    required this.isFirst,
    required this.isSmall,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(top: isFirst ? 0 : 18, bottom: 18),
      decoration: isFirst
          ? null
          : const BoxDecoration(
              border: Border(top: BorderSide(color: _lineSoft)),
            ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 4),
                child: Icon(Icons.bolt, size: 14, color: Colors.amber),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  challenge.challenge,
                  style: AppTheme.lexendRegular(
                    15,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    height: 1.45,
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(
              top: 8,
              left: isSmall ? 0 : 24,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _textMaxWidth),
              child: Text(
                challenge.solution,
                style: AppTheme.lexendRegular(14, color: _bodyText, height: 1.7),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Metrics extends StatelessWidget {
  final List<ProjectMetric> metrics;
  final bool isSmall;

  const _Metrics({required this.metrics, required this.isSmall});

  @override
  Widget build(BuildContext context) {
    final spacing = isSmall ? 22.0 : 36.0;

    return Wrap(
      children: [
        for (var i = 0; i < metrics.length; i++)
          Container(
            padding: EdgeInsets.only(
              top: 4,
              bottom: 4,
              right: i == metrics.length - 1 ? 0 : spacing,
            ),
            margin: EdgeInsets.only(
              right: i == metrics.length - 1 ? 0 : spacing,
            ),
            decoration: i == metrics.length - 1
                ? null
                : const BoxDecoration(
                    border: Border(right: BorderSide(color: _line)),
                  ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  metrics[i].value,
                  style: AppTheme.lexendRegular(
                    isSmall ? 24 : 30,
                    color: _accentText,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  metrics[i].label,
                  style: AppTheme.lexendRegular(
                    11,
                    color: _mutedText,
                    letterSpacing: 0.4,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _BulletList extends StatelessWidget {
  final List<String> items;

  const _BulletList({required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < items.length; i++)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 9),
            decoration: i == 0
                ? null
                : const BoxDecoration(
                    border: Border(top: BorderSide(color: _lineSoft)),
                  ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 2, top: 9),
                  child: Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: _accentText),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    items[i],
                    style:
                        AppTheme.lexendRegular(14, color: _bodyText, height: 1.6),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _SideColumn extends ConsumerWidget {
  final Project project;
  final bool isWide;

  const _SideColumn({required this.project, required this.isWide});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = ref.watch(stringsProvider);
    final all = AppData.of(ref.read(languageProvider)).projects;
    final related = _resolveRelated(project, all);
    final p = project;

    final blocks = <Widget>[
      _SideBlock(
        title: strings.detailFacts,
        hasTopBorder: !isWide,
        child: _Facts(project: p, strings: strings),
      ),
      if (p.stackByLayer.isNotEmpty || p.technologies.isNotEmpty)
        _SideBlock(
          title: strings.detailStack,
          child: _StackLayers(project: p),
        ),
      _SideBlock(
        title: strings.detailLanguages,
        child: _LanguageBreakdown(
          repoName: p.repoName,
          primaryLanguage: p.language,
        ),
      ),
      if (related.isNotEmpty)
        _SideBlock(
          title: strings.detailRelatedProjects,
          child: _RelatedList(projects: related, strings: strings),
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < blocks.length; i++) ...[
          if (i > 0) const SizedBox(height: 34),
          blocks[i],
        ],
      ],
    );
  }

  List<Project> _resolveRelated(Project project, List<Project> all) {
    final related = <Project>[];
    for (final name in project.relatedProjects) {
      final match = all.where(
        (candidate) => candidate.name.toLowerCase() == name.toLowerCase(),
      );
      if (match.isNotEmpty) related.add(match.first);
    }
    return related;
  }
}

class _SideBlock extends StatelessWidget {
  final String title;
  final Widget child;
  final bool hasTopBorder;

  const _SideBlock({
    required this.title,
    required this.child,
    this.hasTopBorder = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: hasTopBorder ? 17 : 0),
      decoration: BoxDecoration(
        border: hasTopBorder
            ? const Border(top: BorderSide(color: _line))
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: AppTheme.lexendRegular(
              10,
              color: _mutedText,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.8,
            ),
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

class _Facts extends StatelessWidget {
  final Project project;
  final AppStrings strings;

  const _Facts({required this.project, required this.strings});

  @override
  Widget build(BuildContext context) {
    final p = project;
    final facts = <MapEntry<String, String>>[
      if (p.role.isNotEmpty) MapEntry(strings.detailRole, p.role),
      if (p.period.isNotEmpty) MapEntry(strings.detailPeriod, p.period),
      if (p.origin.isNotEmpty) MapEntry(strings.detailOrigin, p.origin),
      if (p.language.isNotEmpty) MapEntry(strings.detailLanguage, p.language),
    ];

    return Column(
      children: [
        for (var i = 0; i < facts.length; i++)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 9),
            decoration: i == facts.length - 1
                ? null
                : const BoxDecoration(
                    border: Border(bottom: BorderSide(color: _lineSoft)),
                  ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  facts[i].key,
                  style: AppTheme.lexendRegular(12, color: _mutedText),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    facts[i].value,
                    textAlign: TextAlign.right,
                    style: AppTheme.lexendRegular(
                      12,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _StackLayers extends StatelessWidget {
  final Project project;

  const _StackLayers({required this.project});

  @override
  Widget build(BuildContext context) {
    final p = project;
    if (p.stackByLayer.isEmpty) {
      return Wrap(
        spacing: 6,
        runSpacing: 6,
        children: [
          for (final t in p.technologies) _StackChip(label: t),
        ],
      );
    }

    final layers = p.stackByLayer.entries.toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < layers.length; i++)
          Padding(
            padding: EdgeInsets.only(bottom: i == layers.length - 1 ? 0 : 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  layers[i].key,
                  style: AppTheme.lexendRegular(11, color: _mutedText),
                ),
                const SizedBox(height: 7),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final t in layers[i].value) _StackChip(label: t),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _StackChip extends StatelessWidget {
  final String label;

  const _StackChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: _chipBackground,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: AppTheme.lexendRegular(11, color: _chipText),
      ),
    );
  }
}

/// Répartition des langages du dépôt (barre segmentée + légende en lignes).
/// Les données viennent de l'API GitHub ; sans réponse, le langage principal
/// est affiché seul.
class _LanguageBreakdown extends ConsumerWidget {
  final String repoName;
  final String primaryLanguage;

  const _LanguageBreakdown({
    required this.repoName,
    required this.primaryLanguage,
  });

  static const int _maxVisible = 5;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fetched = ref.watch(repoLanguagesProvider(repoName)).asData?.value ??
        const <String, int>{};

    var entries = fetched.entries.where((e) => e.value > 0).toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    if (entries.isEmpty) {
      entries = [MapEntry(primaryLanguage, 1)];
    }

    final total = entries.fold<int>(0, (sum, e) => sum + e.value);
    final visible = entries.take(_maxVisible).toList();
    final othersSum =
        entries.skip(_maxVisible).fold<int>(0, (sum, e) => sum + e.value);
    final strings = ref.watch(stringsProvider);
    if (othersSum > 0) visible.add(MapEntry(strings.detailOthers, othersSum));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: SizedBox(
            height: 6,
            child: Row(
              children: [
                for (final e in visible)
                  Expanded(
                    flex: (e.value * 1000 / total).round().clamp(1, 1000),
                    child: ColoredBox(color: languageBarColor(e.key)),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        for (final e in visible) _legendRow(e.key, e.value * 100 / total),
      ],
    );
  }

  Widget _legendRow(String name, double percent) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: languageBarColor(name),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              name,
              style: AppTheme.lexendRegular(
                12,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            _formatPercent(percent),
            style: AppTheme.lexendRegular(12, color: _mutedText),
          ),
        ],
      ),
    );
  }

  String _formatPercent(double p) {
    if (p >= 99.95) return '100\u202F%';
    if (p < 0.1) return '< 0,1\u202F%';
    return '${p.toStringAsFixed(1).replaceAll('.', ',')}\u202F%';
  }
}

class _RelatedList extends StatelessWidget {
  final List<Project> projects;
  final AppStrings strings;

  const _RelatedList({required this.projects, required this.strings});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < projects.length; i++)
          Semantics(
            button: true,
            label: strings.openProjectLabel(projects[i].name),
            child: InkWell(
              onTap: () => openProject(context, projects[i]),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: i == projects.length - 1
                    ? null
                    : const BoxDecoration(
                        border: Border(bottom: BorderSide(color: _lineSoft)),
                      ),
                child: Row(
                  children: [
                    Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: categoryColor(projects[i].category),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        projects[i].name,
                        style: AppTheme.lexendRegular(
                          13,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Icon(Icons.arrow_outward, size: 13, color: _accentText),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _ScreenshotStrip extends StatelessWidget {
  final List<String> paths;
  final bool isSmall;

  const _ScreenshotStrip({required this.paths, required this.isSmall});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: isSmall ? 220 : 340,
      child: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(
          dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse},
        ),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: paths.length,
          separatorBuilder: (context, index) => const SizedBox(width: 14),
          itemBuilder: (indexContext, index) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                paths[index],
                fit: BoxFit.cover,
                cacheHeight: 700,
                errorBuilder: (context, error, stackTrace) =>
                    const SizedBox.shrink(),
              ),
            );
          },
        ),
      ),
    );
  }
}
