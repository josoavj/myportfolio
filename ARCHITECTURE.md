# Architecture

## Vue d'ensemble

Portfolio personnel en Flutter (Web, Android, Linux) : une page défilante
(`PortfolioHomePage`) composée de sections, plus une page de détail par projet.
L'état applicatif passe par Riverpod ; les appels réseau (API GitHub) par un
service en couche données.

## Dossiers de `lib/`

| Dossier | Responsabilité |
| --- | --- |
| `constants/` | Couleurs, URLs, durées et contenu du portfolio, un jeu de données par langue (`app_data_fr.dart`, `app_data_en.dart`) derrière `AppData.of()` |
| `l10n/` | Contrat des textes, implémentations FR/EN, langue courante et providers |
| `models/` | Modèles de données (`Project`, `Skill`, `TimelineEntry`, `GitHubStats`) et les énumérations neutres `ProjectCategory` / `TimelineStatus` |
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

## Contenu par langue

- `constants/portfolio_data.dart` : `PortfolioData`, le contrat du contenu
  (parcours professionnel, parcours académique, projets, compétences).
- `constants/app_data_fr.dart` / `constants/app_data_en.dart` : les deux jeux de
  données, même structure, textes traduits.
- `constants/app_data.dart` : `AppData.of(AppLanguage)` choisit le jeu de
  données ; les pages le lisent avec la langue courante.
- Les catégories de projets (`ProjectCategory`) et les statuts de parcours
  (`TimelineStatus`) sont des énumérations de `models/`, traduites à
  l'affichage par `AppStrings`.
- `constants/home_section.dart` : `HomeSection` énumère les sections dans
  l'ordre d'affichage ; `AppStrings.sectionLabel` les nomme et
  `PortfolioHomePage` y associe une ancre par section.

## Recent structural changes

- 2026-12-21 · removed `lib/config/secrets.dart` · held an unused GitHub token; the empty folder is gone

- 2026-12-03 · added `lib/constants/home_section.dart` · lists the home sections in display order, shared by the anchors, the top bar and the labels
- 2026-12-03 · added `ProjectCategory` in `lib/models/project.dart` and `TimelineStatus` in `lib/models/timeline_entry.dart` · replace display ids so labels are checked by the compiler

- 2026-12-03 · added `lib/constants/portfolio_data.dart`, `lib/constants/app_data_fr.dart`, `lib/constants/app_data_en.dart` · hold the content contract and one dataset per language, `AppData` becomes a facade
- 2026-12-03 · changed `lib/widgets/top_bar.dart` · takes an ordered list of section keys, labels come from `AppStrings.sections`

- 2026-12-03 · added `lib/l10n/app_strings.dart`, `lib/l10n/strings_fr.dart`, `lib/l10n/strings_en.dart`, `lib/l10n/language.dart` · hold the strings contract, the french/english texts and the current language providers
- 2026-12-03 · added `lib/services/language_store.dart` · persists the selected language through SharedPreferences
