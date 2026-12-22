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
- L'icône vient de `assets/branding/`. L'image de présentation reste à créer : logo historique sur plaque blanche, fond `green`, « Knowledge is Power ».

## Les captures, dans l'ordre

| # | Écran | Compte de démonstration | Légende |
| --- | --- | --- | --- |
| 1 | Carte de membre | Membre | Ta carte de membre, même sans connexion |
| 2 | Accueil | Membre | Tout l'essentiel d'un coup d'œil |
| 3 | Événements | Membre | Inscris-toi en un geste |
| 4 | Cotisations | Membre | Tes cotisations et tes reçus |
| 5 | Détail d'une opportunité | Membre | Des opportunités selon ton profil |
| 6 | Profil pro | Membre | Ton parcours et tes compétences |
| 7 | Scan des présences | Bureau | Pour le bureau : les présences en un scan |

## Règles

- Thème clair ; une capture sombre en plus est possible.
- Données factices seulement : aucun vrai nom, téléphone, e-mail ou matricule.
- Les données de démonstration portent des mentions « test ». Avant les captures, prévoir des libellés factices plus naturels (« Journée d'intégration », « Assemblée mensuelle ») sans inventer d'événement réel.
- Le QR code des captures vient des mocks, signés par une clé de test : il ne vaut rien sur le vrai serveur.
- Pour la capture 7, utiliser un vrai téléphone, la caméra du simulateur n'affichant rien. Ne viser que la carte factice.
- Heure 9:41 et barre d'état propre sur le simulateur :

```bash
xcrun simctl status_bar booted override --time 9:41 --batteryState charged --batteryLevel 100 --wifiBars 3
```

Prendre la capture :

```bash
xcrun simctl io booted screenshot capture-1.png
```

## Sources

- [Google Play : images de la fiche](https://support.google.com/googleplay/android-developer/answer/9866151?hl=en)
- [Apple : tailles des captures](https://developer.apple.com/help/app-store-connect/reference/app-information/screenshot-specifications/)
