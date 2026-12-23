# Changelog

Toutes les modifications notables de ce projet sont consignées ici.

Le format suit [Keep a Changelog](https://keepachangelog.com/fr/1.0.0/)
et le projet adhère au [versionnage sémantique](https://semver.org/lang/fr/).

## [Unreleased]

### Changed

- Update the release folder tree to match the published web builds and the current symlink (`releases/README.md`).
- Rework the project detail page into a two-column layout with numbered sections, a slim side sheet and no app bar, keeping the existing theme colours (`lib/pages/project_detail_page.dart`).
- Drop the line above the side sheet on wide screens on the project detail page (`lib/pages/project_detail_page.dart`).
- Add the detail page labels for the back link, the side sheet and the language row in French and English (`lib/l10n/strings_fr.dart`).
- Name the local language row of the project fact sheet main language, to tell it apart from the GitHub language breakdown (`lib/l10n/strings_fr.dart`).
- Center the all projects window in a 1200 px column like the other sections, with left-aligned filters and the same card spacing as the projects section (`lib/pages/all_projects_modal.dart`).
- Shrink the mobile menu item text and keep the top bar sharp and opaque while the menu is open, dimming only the page below it (`lib/widgets/top_bar.dart`).
- Turn the top bar into a full-width 64 px glass bar with a blurred backdrop, square corners and no border line, with inline section links on wide screens and a round menu button on small screens (`lib/widgets/top_bar.dart`).
- Give the mobile menu panel the same glass treatment and keep a single close button in the top bar (`lib/widgets/top_bar.dart`).
- Rework the hero around an oversized two-line name and an arched portrait, with the existing dark blue theme colours (`lib/pages/header_section.dart`).
- Move the hero role and specialties into translated strings (`lib/l10n/strings_fr.dart`).
- Turn the hero social links into icon-only buttons and give the CV button a solid theme blue style (`lib/widgets/social_button.dart`, `lib/widgets/cv_download_button.dart`).
- Wait up to 15 seconds for the GitHub statistics API instead of 10 (`lib/services/github_service.dart`).
- Show the GitHub error message instead of fixed, invented figures when the statistics API fails (`lib/services/github_service.dart`).
- Pin `material_ui` to `^1.12.0` (`pubspec.yaml`).

### Fixed

- Empty the release target directory before copying, so a regenerated release keeps no file from an earlier build (`scripts/update-web-release.sh`).
- Animate the avatar halo shadow alpha directly, and drop the shadow on faded elements, so Impeller no longer logs `SetInheritedOpacity` errors every frame on Linux (`lib/pages/header_section.dart`).

### Removed

- Remove the unused `lib/config/secrets.dart` file that held a GitHub token in plain text.

## [3.0.0] - 2026-12-03

### Added

- Add a persistent FR/EN language switch in the top bar (`lib/l10n/language.dart`).
- Translate the hero and about sections to English (`lib/l10n/strings_en.dart`).
- Persist the selected language on the device (`lib/services/language_store.dart`).
- Translate the navigation, journey, skills, projects, contact, footer, GitHub statistics and project detail page (`lib/l10n/strings_en.dart`).
- Add an English dataset for the journey, projects and skills (`lib/constants/app_data_en.dart`).
- Add a `HomeSection` enum tying each anchor to its translated label (`lib/constants/home_section.dart`).

### Changed

- Build the sections below the hero after the first frame, so the hero paints without waiting for the whole page (`lib/pages/portfolio_home_page.dart`).
- Bundle only the assets the app displays, instead of the whole `assets/` folder (`pubspec.yaml`).
- Bundle the Flutter engine with the deployment instead of fetching it from the Google CDN, and hash build files with `--web-content-hash` (`scripts/update-web-release.sh`).
- Serve hashed web files with immutable caching in `vercel.json`, so a repeat visit transfers almost nothing.
- Apply the Lexend font family to the whole theme, including `primaryTextTheme` (`lib/main.dart`).
- Identify project categories and journey statuses by enums instead of display text (`lib/models/project.dart`, `lib/models/timeline_entry.dart`).
- Drive the section anchors by `HomeSection` so menu labels and anchors cannot drift apart (`lib/pages/portfolio_home_page.dart`).
- Read the strings once per build and share them with the helpers (`lib/widgets/github_stats_widget.dart`).
- Resolve related projects in the current language dataset, in a dedicated widget (`lib/pages/project_detail_page.dart`).
- Derive `isOngoing` from the journey status instead of a duplicated boolean (`lib/models/timeline_entry.dart`).

### Fixed

- Remove the em dash from the English profile text (`lib/l10n/strings_en.dart`).
- Refresh the GitHub statistics labels when the language changes (`lib/widgets/github_stats_widget.dart`).

### Removed

- Remove the unused `google_fonts` dependency (`pubspec.yaml`).
- Remove the deferred import of the GitHub stats widget, now required by `--web-content-hash` (`lib/pages/skills_section.dart`).
- Remove the duplicate `githubLoadError` string key, `githubStatsError` covers it (`lib/l10n/app_strings.dart`).
