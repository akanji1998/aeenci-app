# Évolution — Charte graphique (application mobile)

Demande du 22 décembre 2026. Fichiers fournis dans `docs/evolutions/charte-graphique/`.

## Pourquoi

Le site est passé à la charte de l'association : vert foncé `#004706`, vert vif `#179d4f`, jaune `#ffb400`, anthracite `#353635`. Le bleu disparaît et le rouge ne sert plus qu'aux erreurs, refus et retards. L'application garde encore les anciennes couleurs. Le logo en usage redevient aussi le **logo historique** de l'association ; la version modernisée est gardée en réserve. À faire **avant la publication sur les stores** : l'icône et les captures en dépendent.

## Mise en place des fichiers

Depuis `docs/evolutions/charte-graphique/`, une fois la branche créée :

| Fichier fourni | Destination |
| --- | --- |
| `design-system.md` | `docs/design-system.md` |
| `tokens.json` | `docs/design/tokens.json` |
| `logos/` (avec `modernise/`) | `docs/design/logos/` |
| `logos/*.svg` (sans `modernise/`) | `assets/logos/` |

Puis supprime `docs/evolutions/charte-graphique/`. Garde ce document et `docs/design/logos/modernise/`. Le logo modernisé ne va pas dans `assets/` : il n'a pas à être embarqué dans l'application.

## Consignes pour Claude Code

1. Lis ce document, `CLAUDE.md` et `docs/evolutions/charte-graphique/design-system.md`.
2. Pars d'une branche propre : le travail en cours du lot 10 doit être committé et fusionné d'abord.
3. Présente ton plan, attends ma validation, branche `feature/app-charte-graphique`.
4. Aucun écran, texte ou comportement ne change, seulement les couleurs et les images de marque.

## 1. Régénérer le thème

Une fois `docs/design/tokens.json` en place, lance `dart run tool/generate_theme.dart`.

- **Disparaissent** : `blue`, `blueSoft`, `onBlue`, `greenStrong`. Le code ne compile plus à chaque endroit qui les utilise : c'est la liste de travail.
- **Apparaissent** : `greenBright`, `charcoal`, `onCharcoal`, `charcoalSoft`, `yellow`, `onYellow`, `yellowSoft`.
- `link` et `focus` deviennent des alias de `green`.

**Attention au rouge** : les usages décoratifs de `red` compilent toujours. Il faut les chercher un par un (tableau de la section 3).

## 2. `app_theme.dart` et composants

| Rôle du `ColorScheme` | Couleur | Texte posé dessus |
| --- | --- | --- |
| `primary` | `green` | `onGreen` |
| `primaryContainer` | `greenSoft` | `green` |
| `secondary` | `charcoal` | `onCharcoal` |
| `secondaryContainer` | `charcoalSoft` | `ink` |
| `tertiary` | `yellow` | `onYellow` |
| `tertiaryContainer` | `yellowSoft` | `ink` |
| `error` | `danger` | `onGreen` |
| `errorContainer` | `redSoft` | `ink` |

`charcoal` est une couleur d'aplat. En texte ou en icône, utilise `ink`, qui s'adapte au thème sombre ; `charcoal` y serait illisible.

**`AppBadge`** : les tons deviennent `green` (`green` sur `greenSoft`), `charcoal` (`ink` sur `charcoalSoft`), `yellow` (`ink` sur `yellowSoft`) et `red` (`ink` sur `redSoft`). Le texte rouge sur `redSoft` n'atteint que 4,25:1, d'où `ink`.

**`offline_banner.dart`** : fond `charcoalSoft`, icône et texte `ink`.

## 3. Écran par écran

Règle générale : `blueSoft` devient `charcoalSoft`. Le bleu en titre, texte ou icône devient `ink` ; sur un élément cliquable ou une bordure active, il devient `green`. Les cas particuliers :

| Endroit | Avant | Après |
| --- | --- | --- |
| Accueil, pastille de la cloche | rouge | `greenBright` |
| Accueil, compteur « nouvelles » opportunités | rouge sur `redSoft` | `onGreen` sur `green` |
| Accueil et Cotisations, état de la cotisation | rouge dès que ce n'est pas réglé | réglée ou exonérée : vert ; **partielle** : `charcoalSoft` et `ink` ; **impayée** : `redSoft` et `ink` |
| Même état, pastille blanche sur la carte verte | vert ou rouge | réglée : `green` ; partielle : `ink` ; impayée : `red` (couleurs du thème clair, comme aujourd'hui) |
| Carte, bouton « Scanner les présences » | `blue` | `charcoal` et `onCharcoal` |
| Carte expirée (`_ExpiredNotice`) | rouge sur `redSoft` | inchangé : c'est une vraie alerte |
| Événements, bandeau JOE | `green` | `greenBright`, étiquette blanche à texte `green` (thème clair) |
| Événements, bandeau Emploi | `blue` | `charcoal`, étiquette blanche à texte anthracite (thème clair) |
| Événements, bandeau Impact | `greenSoft` | inchangé |
| Événements, bandeau Autre | `blueSoft` | `charcoalSoft`, étiquette `charcoal` et `onCharcoal` |
| Présences, « excusé » | bleu sur `blueSoft` | `ink` sur `charcoalSoft` |
| Opportunités, type bourse | badge rouge | badge `yellow` |
| Opportunités, autres types | vert ou bleu | stage et formation : `green` ; le reste : `charcoal` |
| Opportunités, « Nouvelle » | rouge, bordure bleue | `green`, bordure `green` |
| Notifications, événements, assemblées, opportunités | bleu | `ink` sur `charcoalSoft` |
| Notifications, actualités et annonces | rouge | `ink` sur `yellowSoft` |
| Notifications, point « non lu » | rouge | `greenBright` |
| Profil, « notifications désactivées » | `redSoft` | `yellowSoft` |
| Profil, vitrine active | bordure bleue | bordure `green` |
| Suivi de l'adhésion, étape en cours | bleu sur `blueSoft` | `ink` sur `charcoalSoft` |
| Suivi de l'adhésion, motif du refus | titre rouge sur `redSoft` | titre `ink` sur `redSoft` |
| Scan, coins du viseur | `green` | `yellow` : le vert foncé disparaît sur l'image de la caméra |
| Scan, fond derrière la caméra | `ink` | `charcoal` : `ink` est presque blanc en thème sombre |

Restent en rouge : carte expirée, erreurs de formulaire et de chargement, scan refusé, suppression du compte.

**Vert vif et jaune** : `greenBright` ne porte jamais de petit texte (blanc dessus : 3,5:1) et n'en est jamais un. `yellow` n'est jamais du texte sur fond clair (1,7:1). Vérifie en particulier qu'aucun texte n'est posé directement sur le bandeau JOE.

L'écran de démonstration du design system (`design_demo_screen.dart`) montre les nouvelles couleurs et les quatre tons de badge.

## 4. Logo, icône et écran de démarrage

1. Le logo historique garde les mêmes noms de fichiers : aucun chemin ne change dans le code. `aeenci-logo-blanc.svg` est le logo sur une plaque blanche (carte de membre), et `aeenci-symbole.svg` le logo entier sur une plaque carrée. Ne les recolore pas : le rouge et le bleu leur appartiennent. Vérifie que `flutter_svg` les affiche bien, et qu'ils ne descendent pas sous 44 pixels logiques.
   Dans `render_brand_assets_test.dart`, passe `icon` à `symbol: 900` et `icon_foreground` à `symbol: 800` : le logo est plus large que l'ancien symbole et ses pointes doivent rester dans la zone sûre d'Android. Corrige les commentaires qui parlent du personnage de couleur `ink`.
2. Dans `flutter_native_splash.yaml`, remplace `#fbfaf6` par `#fafaf8` (commentaire compris). Le fond sombre `#0f1713` ne change pas.
3. Régénère, dans cet ordre :

```bash
flutter test tool/brand/render_brand_assets_test.dart
dart run flutter_launcher_icons
dart run flutter_native_splash:create
```

4. Contrôle que `values-v31/styles.xml` porte bien `#fafaf8`. L'icône de notification est blanche : rien à changer.

## 5. Tests

- `app_theme_test.dart` :
  - `secondary` vaut `charcoal` ;
  - **vide `_knownContrastGaps`** : les écarts connus du vert disparaissent (10,6:1 sur `surface`, 9,7:1 sur `greenSoft`), et le couple `red / red-soft` est remplacé par `ink / red-soft` ;
  - couples à ajouter : `onCharcoal / charcoal`, `ink / charcoalSoft`, `green / charcoalSoft`, `onYellow / yellow`, `ink / yellowSoft` ;
  - couple à 3:1 au moins : `greenBright / surface`.
- `design_demo_screen_test.dart` : tons renommés.
- `theme_generator_test.dart` : le groupe `docs/design/tokens.json` lit le vrai fichier et attend l'ancien `#008751` ; à mettre à jour. Les autres groupes utilisent leurs propres couleurs d'exemple.
- Les tests d'accessibilité du lot 10 passent en clair et en sombre.

## 6. Documentation

- `docs/design-system.md` : version fournie, avec la nouvelle section « Logo ».
- `docs/cahier-des-charges.md` : l'association a été fondée en **1979**, pas en 1972 (trois endroits).
- `CLAUDE.md` : ajoute que les maquettes `docs/maquettes/*.dc.html` portent encore les anciennes couleurs. Elles valent pour la structure et les textes ; pour les couleurs, `tokens.json` fait foi.

## Critère de fin

`flutter analyze`, `dart format` et `flutter test` au vert. Aucune occurrence de `blue` dans `lib/`. Chaque écran relu en clair et en sombre, le scan essayé sur un téléphone réel, l'icône et l'écran de démarrage vérifiés sur Android et iOS.
