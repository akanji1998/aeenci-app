# AEENCI

Le design system de la plateforme numérique de l'AEENCI (Association des Élèves et Étudiants Nigérians en Côte d'Ivoire) : le site aeenci.com, l'espace membre, la plateforme de gestion et, en V2, l'application mobile. Il traduit l'identité historique de l'association, fondée en 1979, dans un registre **jeune et dynamique**, tourné vers les élèves et les étudiants.

Les couleurs suivent la charte graphique de l'association : vert foncé `#004706`, vert vif `#179d4f`, jaune `#ffb400` et anthracite `#353635`. Ce guide est volontairement court : couleurs, typographie, espacements et rayons. Les composants viendront avec les maquettes du site.

## Principes

1. **Énergie, pas agitation.** Des aplats francs, de grands titres, des formes arrondies ; une seule idée forte par écran.
2. **Le vert mène.** Le vert foncé est la couleur de l'association, le vert vif l'anime. L'anthracite structure, le jaune ponctue. Jamais les quatre à parts égales.
3. **La forme ruban.** Les rubans du logo deviennent la signature visuelle : boutons, badges et filtres en pilule (`radius-pill`), blocs aux coins généreux (`radius-lg`).
4. **Les membres au premier plan.** Photos réelles des membres, des lauréats et des événements plutôt qu'illustrations génériques.
5. **Léger et lisible sur mobile.** La majorité des visiteurs viennent d'un smartphone, souvent en connexion mobile : peu d'effets, images compressées, texte d'au moins 16px.

## Ton et rédaction

- **Direct et chaleureux.** Phrases courtes, verbes d'action : « Adhère », « Découvre la JOE 2026 », « Mets ton profil en avant ».
- **Tutoiement** sur les pages tournées vers les élèves et étudiants (accueil, adhésion, événements) ; **vouvoiement** dans les échanges officiels (recruteurs, partenaires, reçus).
- **Fierté sans emphase.** On montre les réussites (lauréats, aînés, parcours) par des faits et des chiffres plutôt que par des superlatifs.
- **La devise** « Knowledge is Power » reste en anglais, telle qu'elle figure sur le logo ; elle peut porter l'accroche de l'accueil.
- **Bilingue à terme.** Les textes sont en français en V1 ; prévoir la place pour l'anglais (libellés courts, pas de texte dans les images).

## Couleurs

| Token | Rôle |
| --- | --- |
| `green` (`#004706`) | Couleur principale : boutons d'action, liens (`link`), focus (`focus`), grands blocs, petit texte de marque. |
| `green-bright` (`#179d4f`) | Accent : mot fort d'un grand titre, chiffres clés, icônes, aplats sans texte. |
| `green-soft` | Fond teinté des sections et badges verts. |
| `charcoal` (`#353635`) | Bandeaux, bouton secondaire, badges pleins. |
| `charcoal-soft` | Encarts et étiquettes de catégorie. |
| `yellow` (`#ffb400`) | Accent rare : rang d'un lauréat, bouton sur bandeau anthracite, repères. |
| `yellow-soft` | Fond teinté chaud. |
| `ink` (`#353635`), `ink-muted` | Texte principal et secondaire. |
| `surface`, `surface-raised`, `line` | Fonds, cartes, filets. |
| `red`, `red-soft` | Hors charte : erreurs (`danger`), refus et retards seulement. |

Règles :

- **Proportions indicatives d'un écran** : neutres environ 70 %, verts 20 %, anthracite 7 %, jaune 3 %.
- Un bouton principal est **toujours** `green` avec un libellé `on-green`. Un seul bouton principal par zone. Sur un bandeau `charcoal`, il passe en `yellow` avec un libellé `on-yellow` (variante `accent`) : le vert foncé ne s'y détache pas.
- `green-bright` ne porte pas de petit texte et n'en est pas un : blanc sur `#179d4f` n'atteint que 3,5:1. Il convient aux grands titres et aux icônes (3:1).
- `yellow` ne sert jamais de texte sur fond clair ; sur un aplat `yellow`, le texte est `on-yellow`.
- Le rouge n'est jamais décoratif : il signale une erreur.
- Texte sur fond teinté : `green` ou `ink` sur `green-soft` et `charcoal-soft`, `ink` sur `yellow-soft` et `red-soft`.
- Hors `green-bright`, les couples texte/fond listés ici respectent un contraste d'au moins 4,5:1 dans les deux thèmes.

## Typographie

- **Bricolage Grotesque** (`display`) pour les titres : un caractère expressif et contemporain, qui donne l'énergie « jeune » sans perdre en sérieux. Graisses 600 à 800.
- **Plus Jakarta Sans** (`sans`) pour le texte : très lisible sur mobile, chaleureux, avec des chiffres nets pour les statistiques et les montants.
- Les deux sont des polices Google Fonts, gratuites, à charger en `display=swap`.
- Styles : `display-xl` (titre du héros), `display` (titres de grandes sections), `h1` à `h3`, `body-lg` (chapeaux), `body` (texte courant), `small` (métadonnées), `label` (boutons, badges, étiquettes).
- Un titre `display-xl` par page au plus ; le texte courant ne descend jamais sous `body` (16px).

## Espacements et rayons

- Grille de 4px : `space-1` à `space-20`. Marges de page `space-4` sur mobile, `space-6` et plus sur grand écran ; sections séparées par `space-12` (mobile) à `space-20` (grand écran).
- `radius-pill` pour tout ce qui est cliquable et court (boutons, badges, filtres) : c'est la forme ruban.
- `radius-md` pour les cartes et les images, `radius-lg` pour les grands blocs (héros, visuels d'événements), `radius-sm` pour les champs de formulaire.
- Peu d'ombres : on sépare par des aplats de couleur et des filets `line` plutôt que par des ombres portées.

## Logo

Le logo en usage est le **logo historique** de l'association : deux rubans verts, le nom AEENCI en rouge, l'étudiant au livre en noir et la devise « Knowledge is Power » en bleu. Il a été vectorisé tel quel à partir de l'image d'origine. **Ses couleurs lui sont propres** : le rouge et le bleu du logo ne sont pas des couleurs de l'interface, et on ne le recolore pas.

Trois fichiers, dans `docs/design/logos/` :

- **Logo complet** (`aeenci-logo.svg`), sur fond clair.
- **Logo sur fond coloré ou sombre** (`aeenci-logo-blanc.svg`) : le même logo sur une plaque blanche arrondie. Il n'existe pas de version monochrome.
- **Format carré** (`aeenci-symbole.svg`) : le logo entier sur une plaque blanche carrée, pour l'icône du site, de l'application et des réseaux sociaux.

Le logo contient beaucoup de détails : au moins 44px dans l'interface, 96px et plus dès que la place le permet. Dans l'en-tête du site, il est suivi du nom **AEENCI** composé en `display` 800, couleur `green`.

**Logo modernisé, en réserve.** La version simplifiée aux couleurs de la charte est conservée dans `docs/design/logos/modernise/`, sous les mêmes noms de fichiers, pour un futur changement. Elle n'est utilisée nulle part et ne doit pas être supprimée.

## Iconographie et images

- Icônes **au trait**, 1,75px, coins arrondis, une seule couleur (`ink`, `ink-muted` ou la couleur du contexte). Une bibliothèque libre comme Lucide convient.
- Photos : membres, lauréats, événements, en situation réelle, recadrées dans `radius-md` ou `radius-lg`. Pas de photos de banque d'images génériques.
- Aucun texte incrusté dans les images (traduction et accessibilité).
