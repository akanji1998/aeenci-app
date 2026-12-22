# Données et confidentialité

Réponses proposées pour les formulaires des stores, établies à partir de l'application, du contrat d'API et du backend. Elles engagent l'association : à relire par le bureau avant l'envoi, et à refaire si une donnée ou un paquet s'ajoute.

## En bref

- Aucune publicité, aucun outil de mesure d'audience, aucune vente de données, aucun suivi publicitaire.
- Les données servent au fonctionnement de l'application et à la gestion de l'association.
- Les échanges avec l'API passent par HTTPS en production.
- Le compte se supprime dans l'application : **Profil → Supprimer mon compte**.
- La localisation du téléphone n'est pas demandée. La ville est saisie par le membre.

## Données traitées

« Obligatoire » veut dire que l'association en a besoin pour gérer l'adhésion.

| Donnée | Exemples | Obligatoire | Google Play | App Store |
| --- | --- | --- | --- | --- |
| Identité | Nom, prénoms | Oui | Infos personnelles : nom | Coordonnées : nom |
| Contacts | E-mail, téléphone, WhatsApp | Oui, sauf WhatsApp | E-mail, numéro de téléphone | E-mail, numéro de téléphone |
| Adresse | Adresse, ville | Ville seulement | Adresse | Adresse physique |
| Identifiants | Compte, matricule | Oui | Identifiants utilisateur | Identifiant d'utilisateur |
| État civil et parcours | Sexe, naissance, nationalité, études, profil pro | En partie | Infos personnelles : autres infos | Autres données |
| Photo | Photo de membre, image d'une réalisation | Non | Photos | Photos ou vidéos |
| Documents | CV, fichier d'une réalisation | Non | Fichiers et documents | Autre contenu utilisateur |
| Cotisations | Montants, dates, moyens de paiement, reçus | Oui | Infos financières : historique des achats | Historique des achats |
| Vie associative | Inscriptions, présences, opportunités vues ou retenues, notifications lues | Oui | Activité dans les applis : autres actions | Interactions avec le produit |
| Téléphone | Jeton de notification, système, version de l'application, nom d'appareil de la session | Non pour les notifications | Identifiants d'appareil ou autres | Identifiant de l'appareil |

- **Finalités** : fonctionnement de l'application et gestion du compte ; pour les opportunités, aussi la personnalisation, car le bureau les cible selon le profil.
- **App Store** : toutes ces données sont « liées à l'utilisateur » ; aucune ne sert au « suivi ».
- **Nationalité** : le membre la déclare. Elle peut être rapprochée de l'origine ethnique, que les deux stores traitent à part. Ne pas cocher « origine ethnique » sauf avis contraire du bureau, mais citer la nationalité dans la politique de confidentialité.
- **Numéro de carte ou de compte bancaire** : jamais demandé.

### Services de Google

- **Firebase Cloud Messaging** (Android et iOS) reçoit un identifiant d'installation pour livrer les notifications.
- **ML Kit** lit les QR codes sur Android. L'image reste sur le téléphone, mais Google indique que ses bibliothèques peuvent envoyer des données techniques (modèle, version, performances). Avant de remplir le formulaire, vérifier la page « Data disclosure » de ML Kit et celle de Firebase ; déclarer si besoin « Infos et performances des applis : diagnostics ».

### Ce qui reste sur le téléphone

- Le jeton de connexion, dans le stockage sécurisé du système.
- Une copie des données pour l'usage hors connexion, vidée à la déconnexion et à la suppression du compte.
- Les scans faits sans réseau par le bureau, jusqu'à leur envoi.
- Les images de la caméra pendant le scan : ni enregistrées ni envoyées.

## Partage

- **Vitrine de talents** : profil publié sur le site après consentement explicite et validation du bureau. Téléphone et e-mail exclus.
- **CV pour une offre** : transmis au recruteur seulement si le membre coche l'accord, pour cette offre.

Dans les deux cas, le membre est informé et donne son accord. Google Play dispense en général ce type de transfert de la rubrique « données partagées » ; la réponse proposée est donc **Aucun partage**. Les deux cas doivent en revanche figurer dans la politique de confidentialité.

## Permissions

| Permission | Raison |
| --- | --- |
| Appareil photo | Photo de membre ; scan des cartes par le bureau |
| Notifications | Messages de l'association, après un écran d'explication |
| Photos (iOS) | Choisir sa photo de membre |
| Calendrier (iOS) | Ajouter un événement ; rien n'est lu ni envoyé |
| Internet, état du réseau, vibration, réveil | Fonctionnement et notifications |

**Android : photos, vidéos et sons.** Le paquet `open_filex` ajoutait `READ_MEDIA_IMAGES`, `READ_MEDIA_VIDEO` et `READ_MEDIA_AUDIO`. L'application n'en a pas besoin : elle les retire dans `AndroidManifest.xml`. Google Play réserve les deux premières aux applications qui ne peuvent pas se contenter du sélecteur de photos. Si la console les réclame après une mise à jour de paquet, vérifier ce retrait plutôt que de remplir la déclaration.

## Suppression du compte

Ce que fait réellement le backend :

| Supprimé | Conservé par l'association |
| --- | --- |
| Compte de connexion, sessions et jetons | Fiche de membre, parcours et profil pro, **CV compris** |
| Téléphones enregistrés, notifications et réglages | Cotisations, paiements et reçus |
| Publication dans la vitrine de talents | Présences aux assemblées |

Si l'historique de l'association cite le compte (par exemple un paiement saisi par un trésorier), il est anonymisé au lieu d'être effacé.

La conservation du CV est à trancher ([README.md](README.md), décision 2). Google Play demande que la suppression du compte entraîne celle des données associées, sauf raison légitime annoncée clairement.

### Page `https://aeenci.com/supprimer-mon-compte`

Elle doit :

- citer **AEENCI**, comme sur la fiche du store ;
- expliquer le chemin dans l'application : Profil → Supprimer mon compte ;
- permettre une demande **sans l'application** : formulaire ou adresse e-mail ;
- dire ce qui est supprimé, ce qui est conservé, pourquoi et combien de temps ;
- indiquer un délai de traitement : `[DÉLAI]`.

### Page `https://aeenci.com/confidentialite`

Elle doit couvrir : qui est responsable et comment le contacter ; les données du tableau ci-dessus et leur usage ; Google (Firebase, ML Kit) et l'hébergeur ; la vitrine et les CV ; les durées de conservation ; les droits d'accès, de correction et de suppression ; les membres mineurs ; la loi n° 2013-450 et l'ARTCI.

## Classification du contenu

- Violence, sexualité, langage grossier, drogues, jeux d'argent : **non**.
- Messagerie ou discussion entre membres : **non**.
- Contenu créé par les membres : photo, CV et réalisations. Rien n'est visible des autres membres dans l'application ; la vitrine du site est validée par le bureau.
- Accès au web sans restriction : **non**, les liens s'ouvrent dans le navigateur.
- Public cible (Google Play) : `[À DÉCIDER PAR LE BUREAU]`.

## Sources

- [Google Play : permissions sensibles](https://support.google.com/googleplay/android-developer/answer/16558241?hl=en)
- [Google Play : suppression du compte](https://support.google.com/googleplay/android-developer/answer/13327111?hl=en)
- [Apple : détails de confidentialité](https://developer.apple.com/app-store/app-privacy-details/)
- [Apple : classification par âge](https://developer.apple.com/help/app-store-connect/reference/app-information/age-ratings-values-and-definitions/)
