# Captures et images

## Formats

| Image | Format |
| --- | --- |
| Google Play : icône | 512 × 512, PNG |
| Google Play : image de présentation | 1024 × 500, JPEG ou PNG sans transparence |
| Google Play : téléphone | 2 captures au moins ; viser 4 ou plus, 1080 × 1920 (9:16) |
| App Store : iPhone | 1 au moins, 10 au plus ; 1320 × 2868 (écran 6,9 pouces), sans transparence |
| App Store : iPad | 2064 × 2752, seulement si l'iPad est gardé |

- Les pages d'Apple ne donnent pas toutes la même taille d'iPhone exigée : suivre celle qu'affiche App Store Connect. Le simulateur iPhone 17 Pro Max produit du 1320 × 2868.
- Les téléphones récents sont plus allongés que 9:16 : pour Google Play, poser la capture sur un fond aux couleurs de la charte, au format 1080 × 1920.

## Images prêtes

Faites le 23 décembre 2026, avec les données de démonstration.

- `captures/app-store/` : six captures JPEG de 1320 × 2868, à envoyer telles quelles.
- `captures/google-play/` : les six mêmes au format 1080 × 1920, avec leur légende et sans la barre d'état de l'iPhone ; `presentation.jpg` (1024 × 500) ; `icone.png` (512 × 512).

| # | Fichier | Compte de démonstration | Légende |
| --- | --- | --- | --- |
| 1 | `1-carte` | Membre | Ta carte de membre, même sans connexion |
| 2 | `2-accueil` | Membre | Tout l'essentiel d'un coup d'œil |
| 3 | `3-evenements` | Membre | Inscris-toi en un geste |
| 4 | `4-cotisations` | Membre | Tes cotisations et tes reçus |
| 5 | `5-opportunites` | Membre | Des opportunités selon ton profil |
| 6 | `6-profil-pro` | Bureau | Ton parcours et tes compétences |

**Facultatif, à faire sur un vrai téléphone** : le scan des présences (compte Bureau), « Pour le bureau : les présences en un scan ». Le simulateur n'a pas de caméra. Ne viser que la carte factice.

## Règles

- Thème clair ; une capture sombre en plus est possible.
- Données factices seulement : aucun vrai nom, téléphone, e-mail ou matricule.
- Le QR code des captures vient des mocks, signés par une clé de test : il ne vaut rien sur le vrai serveur.

## Refaire les images

1. Installer l'application en saveur `dev` avec `USE_MOCKS=true` sur le simulateur iPhone 17 Pro Max, et l'ouvrir **depuis l'écran d'accueil** : lancée autrement, elle peut afficher le nom de l'application précédente en haut à gauche.
2. Régler la barre d'état :

   ```bash
   xcrun simctl status_bar booted override --time 9:41 --batteryState discharging --batteryLevel 100 --wifiBars 3 --cellularMode active --cellularBars 4
   ```

3. Prendre chaque capture, puis la convertir en JPEG (l'App Store refuse la transparence) :

   ```bash
   xcrun simctl io booted screenshot 1-carte.png
   ```

   ```bash
   sips -s format jpeg -s formatOptions 95 1-carte.png --out docs/publication/captures/app-store/1-carte.jpg
   ```

4. Composer les images Google Play, puis convertir de même les PNG produits dans `captures/google-play/` :

   ```bash
   flutter test tool/brand/render_store_assets_test.dart
   ```

## Sources

- [Google Play : images de la fiche](https://support.google.com/googleplay/android-developer/answer/9866151?hl=en)
- [Apple : tailles des captures](https://developer.apple.com/help/app-store-connect/reference/app-information/screenshot-specifications/)
