# Architecture

## Vue d'ensemble

Portfolio personnel en Flutter (Web, Android, Linux) : une page défilante
(`PortfolioHomePage`) composée de sections, plus une page de détail par projet.
L'état applicatif passe par Riverpod ; les appels réseau (API GitHub) par un
service en couche données.

## Dossiers de `lib/`

| Dossier | Responsabilité |
| --- | --- |
| `config/` | Configuration locale non versionnée de façon sensible |
| `constants/` | Couleurs, URLs, durées et contenu du portfolio (projets, parcours, compétences) |
| `l10n/` | Contrat des textes, implémentations FR/EN, langue courante et providers |
| `models/` | Modèles de données (`Project`, `Skill`, `TimelineEntry`, `GitHubStats`) |
| `pages/` | Sections de la page d'accueil et page de détail projet (couche présentation) |
| `services/` | Accès aux systèmes externes : API GitHub, cache, lanceur d'URL, préférence de langue |
| `utils/` | Thème, animations, styles de catégorie et de langage |
| `widgets/` | Composants réutilisables (barre du haut, cartes, badges, timeline) |

## Localisation

- `l10n/app_strings.dart` : `AppStrings`, le contrat des textes affichés
  (libellés d'interface, contenu traduit, formats).
- `l10n/strings_fr.dart` : `FrStrings`, texte de référence en français.
- `l10n/strings_en.dart` : `EnStrings extends FrStrings`, qui ne redéfinit que
  les textes traduits ; tout le reste retombe sur le français. Traduire une
  nouvelle section = ajouter des `@override` dans cette classe.
- `l10n/language.dart` : `AppLanguage` (code ISO + libellé), `LanguageStore`
  (contrat de persistance), `LanguageNotifier` et les providers
  `languageProvider` / `stringsProvider`.
- `services/language_store.dart` : `PrefsLanguageStore`, implémentation de
  `LanguageStore` sur `SharedPreferences`.
- Le store est injecté au démarrage (`main.dart`) avant le premier rendu ; une
  valeur absente ou inconnue retombe sur le français.

## Recent structural changes

- 2026-12-03 · added `lib/l10n/app_strings.dart`, `lib/l10n/strings_fr.dart`, `lib/l10n/strings_en.dart`, `lib/l10n/language.dart` · hold the strings contract, the french/english texts and the current language providers
- 2026-12-03 · added `lib/services/language_store.dart` · persists the selected language through SharedPreferences
