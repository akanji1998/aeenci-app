# Publication sur les stores

Tout ce qu'il faut pour publier l'application sur Google Play et l'App Store. Préparé le 22 décembre 2026 à partir du code, du contrat d'API et du backend.

| Document | Contenu |
| --- | --- |
| [fiche-stores.md](fiche-stores.md) | Nom, descriptions, mots-clés, catégorie, notes de version |
| [donnees-et-confidentialite.md](donnees-et-confidentialite.md) | Réponses aux formulaires de données, permissions, suppression du compte |
| [verificateurs.md](verificateurs.md) | Accès et consignes pour les vérificateurs |
| [captures.md](captures.md) | Captures d'écran et images à fournir |

Les règles des stores changent : en cas d'écart, la console fait foi.

## Bloquant avant tout envoi

- [ ] **Les adresses en ligne.** Le 22 décembre 2026, `aeenci.com`, `api.aeenci.com` et `gestion.aeenci.com` ne répondaient pas (nom de domaine introuvable). Sans l'API, un vérificateur ne peut pas se connecter.
- [ ] **`https://aeenci.com/confidentialite`** : politique de confidentialité, demandée par les deux stores.
- [ ] **`https://aeenci.com/supprimer-mon-compte`** : demandée par Google Play, voir [donnees-et-confidentialite.md](donnees-et-confidentialite.md).
- [ ] **Une adresse d'assistance** lue par quelqu'un, à mettre aussi dans `support_email` de `/app/config`.
- [ ] **Les comptes développeur au nom de l'association.** Pour un compte d'organisation, Google demande un numéro D-U-N-S : s'y prendre tôt.
- [ ] **Les comptes de vérification** créés sur le serveur de production.

## Décisions du bureau

1. **Âge du public.** Les membres sont des élèves et des étudiants : quel est l'âge minimum ? La réponse conditionne le « public cible » de Google Play et, pour les mineurs, l'accord des parents. L'application ne demande et ne vérifie aucun âge ; la demande d'adhésion exige seulement une date de naissance passée.
2. **CV et profil pro après suppression du compte.** Aujourd'hui, le backend retire la vitrine mais garde la fiche, avec le CV et le profil pro. Garder les cotisations et les paiements se justifie ; garder un CV se justifie mal. Recommandation : effacer le CV, les expériences et les réalisations avec le compte (à faire dans le backend et le contrat).
3. **Durées de conservation**, et formalités auprès de l'ARTCI (loi n° 2013-450), à écrire dans la politique de confidentialité.
4. **iPad.** Le projet iOS accepte l'iPad : Apple demandera alors des captures iPad et testera dessus. Recommandation : iPhone seulement pour la première version, car les écrans n'ont été conçus et vérifiés que sur téléphone.

## Google Play, dans l'ordre

1. Créer l'application : nom « AEENCI », français, application, gratuite.
2. Activer la signature d'application Play, puis construire l'App Bundle (README du dépôt, « Signature et versions »).
3. Remplir « Contenu de l'application » : confidentialité, accès, publicités (non), classification, public cible, sécurité des données, suppression du compte.
4. Remplir la fiche et envoyer les images.
5. Publier d'abord en **test interne**, avec quelques membres du bureau, puis en production. La console indique si un test fermé est exigé avant la production.
6. Reporter l'empreinte SHA-256 de la clé de signature **Play** dans `assetlinks.json` ([liens-universels.md](../liens-universels.md)).

## App Store, dans l'ordre

1. Créer l'identifiant `com.aeenci.app` avec Push Notifications et Associated Domains.
2. Créer l'application dans App Store Connect, en français.
3. Construire et envoyer l'archive avec Xcode, puis tester avec **TestFlight** sur un vrai iPhone, notifications comprises.
4. Remplir la confidentialité, la classification par âge et la fiche.
5. Déclaration de chiffrement : l'application utilise HTTPS et vérifie une signature Ed25519 ; elle ne chiffre pas de contenu elle-même. Ce sont des usages en général exemptés, mais la réponse engage l'association : la personne titulaire du compte la donne dans la console.
6. Envoyer en vérification avec les notes de [verificateurs.md](verificateurs.md).

## Avant chaque envoi

- [ ] `N` augmenté dans `version: X.Y.Z+N`
- [ ] `flutter analyze`, `dart format`, `flutter test` et parcours d'intégration au vert
- [ ] Construction avec l'API de production, jamais avec `USE_MOCKS=true`
- [ ] Connexion, carte, reçu PDF et scan essayés sur un vrai téléphone, contre le vrai serveur
- [ ] Après la mise en ligne : `latest_version` et `store_urls` à jour dans `/app/config`
