# Portfolio

Mon portfolio personnel, développé avec **Flutter** et **Dart**. Il présente mon parcours de développeur fullstack mobile et backend, mes compétences, mes projets et mes expériences.

**Lien de la version Web** : [josoavj-portfolio.vercel.app](https://josoavj-portfolio.vercel.app)

## Plateformes

Web, Android, et Linux, à partir d'une seule base de code.

## Stack

Flutter, Dart, Riverpod, API GitHub. Site Web sur Vercel, fonction serverless (statistiques GitHub) sur Netlify.

## Conventions de rédaction

- Pas de tiret cadratin (`—`) dans les textes affichés : préférer les parenthèses, la virgule ou les deux-points.

## Déploiement

Vercel publie le build pré-compilé du dossier `releases/current` (voir `vercel.json`), sans étape de build côté hébergeur. Netlify n'héberge que la fonction serverless `netlify/functions/github-stats.js` (voir `netlify.toml`) et ne publie pas le site Web.

## Structure de `lib/`

| Dossier | Contenu |
| --- | --- |
| `constants/` | Données du portfolio (projets, compétences, expériences, formation) |
| `models/` | Modèles (`Project`, `Skill`, ...) |
| `pages/` | Sections de la page d'accueil et pages de détail |
| `widgets/` | Composants réutilisables |
| `services/` | API GitHub, cache, préférence de langue et providers Riverpod |
| `l10n/` | Textes de l'interface et sélection de la langue (FR/EN) |
| `utils/` | Thème, animations, extensions |
