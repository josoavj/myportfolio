# Changelog

Toutes les modifications notables de ce projet sont consignées ici.

Le format suit [Keep a Changelog](https://keepachangelog.com/fr/1.0.0/)
et le projet adhère au [versionnage sémantique](https://semver.org/lang/fr/).

## [Unreleased]

### Added

- Add a persistent FR/EN language switch in the top bar (`lib/l10n/language.dart`).
- Translate the hero and about sections to English (`lib/l10n/strings_en.dart`).
- Persist the selected language on the device (`lib/services/language_store.dart`).
- Translate the navigation, journey, skills, projects, contact, footer, GitHub statistics and project detail page (`lib/l10n/strings_en.dart`).
- Add an English dataset for the journey, projects and skills (`lib/constants/app_data_en.dart`).

### Changed

- Build the sections below the hero after the first frame, so the hero paints without waiting for the whole page (`lib/pages/portfolio_home_page.dart`).
- Bundle only the assets the app displays, instead of the whole `assets/` folder (`pubspec.yaml`).
- Bundle the Flutter engine with the deployment instead of fetching it from the Google CDN, and hash build files with `--web-content-hash` (`scripts/update-web-release.sh`).
- Serve hashed web files with immutable caching in `vercel.json`, so a repeat visit transfers almost nothing.
- Apply the Lexend font family to the whole theme, including `primaryTextTheme` (`lib/main.dart`).
- Identify project categories and journey statuses by ids instead of display text (`lib/utils/category_style.dart`).
- Drive the section anchors by index so the menu labels can be translated (`lib/pages/portfolio_home_page.dart`).

### Fixed

- Remove the em dash from the English profile text (`lib/l10n/strings_en.dart`).

### Removed

- Remove the unused `google_fonts` dependency (`pubspec.yaml`).
- Remove the deferred import of the GitHub stats widget, now required by `--web-content-hash` (`lib/pages/skills_section.dart`).
