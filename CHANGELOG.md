# Changelog

Toutes les modifications notables de ce projet sont consignées ici.

Le format suit [Keep a Changelog](https://keepachangelog.com/fr/1.0.0/)
et le projet adhère au [versionnage sémantique](https://semver.org/lang/fr/).

## [Unreleased]

### Added

- Add a persistent FR/EN language switch in the top bar (`lib/l10n/language.dart`).
- Translate the hero and about sections to English (`lib/l10n/strings_en.dart`).
- Persist the selected language on the device (`lib/services/language_store.dart`).

### Changed

- Build the sections below the hero after the first frame, so the hero paints without waiting for the whole page (`lib/pages/portfolio_home_page.dart`).
- Cache the web build with an offline-first service worker, replacing the stub that unregistered itself and reloaded the page (`scripts/update-web-release.sh`).
- Bundle only the assets the app displays, instead of the whole `assets/` folder (`pubspec.yaml`).

### Fixed

- Remove the em dash from the English profile text (`lib/l10n/strings_en.dart`).

### Removed

- Remove the unused `google_fonts` dependency (`pubspec.yaml`).
