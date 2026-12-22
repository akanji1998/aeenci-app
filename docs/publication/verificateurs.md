# Accès pour les vérificateurs

L'application est réservée aux membres et n'a pas d'inscription : sans compte fourni, elle sera refusée.

## Comptes à créer en production

| Compte | À prévoir |
| --- | --- |
| **Membre** | Fiche validée avec matricule, une cotisation payée en partie, un paiement **avec** reçu, une inscription à un événement à venir, une opportunité reçue |
| **Bureau** | Mêmes données, plus le droit `attendance.scan`. Il lui faut **une fiche de membre** : sans fiche, l'application refuse le compte |

- Noms manifestement factices (« Membre TEST »), exclus des statistiques et des relances.
- Une **assemblée du jour ou de la veille** doit exister pendant la vérification : sinon, il n'y a rien à scanner. Prévoir d'en créer une si la vérification dure.
- Les mots de passe se saisissent dans les consoles, **jamais dans ce dépôt**.
- Si le vérificateur supprime le compte Membre, le recréer avant l'envoi suivant.
- La double authentification de la plateforme web ne doit pas bloquer la connexion de ces comptes dans l'application : à essayer.

## Texte pour les deux consoles

En anglais, langue de travail des équipes de vérification.

```text
AEENCI is the members' app of the Association of Nigerian Pupils and Students in Côte d'Ivoire. The interface is in French.

ACCESS
The app is for existing members. There is no sign-up in the app: membership applications are made on our website and approved by the association. Please use the test accounts provided.

MEMBER ACCOUNT
1. Enter the e-mail and password, then tap "Se connecter".
2. The notification screen can be skipped with "Plus tard".
3. Tabs: Accueil (home), Carte (membership card with QR code), Événements (events), Cotisations (membership fees and PDF receipts), Profil (profile).

COMMITTEE ACCOUNT
On the home screen, tap "Scanner les présences" to record attendance. The camera reads the QR code shown in the "Carte" tab of the member account on a second device. Images are not stored or sent.

PAYMENTS
The app does not take payments and sells nothing. It shows membership fees already recorded by the treasurer, and explains how to pay the association directly. These are real-world membership fees, not digital content.

ACCOUNT DELETION
Profil > "Supprimer mon compte" > enter the password > confirm.

PERMISSIONS
Camera: member photo and attendance scanning. Photos: member photo. Calendar: adding an event on request. Notifications: association news, optional.
```

## Questions probables

| Question | Réponse |
| --- | --- |
| Pourquoi ne peut-on pas s'inscrire ? | L'adhésion est validée par le bureau ; elle se demande sur `aeenci.com/adhesion` |
| Pourquoi ne pas utiliser l'achat intégré ? | Une cotisation d'association n'est pas un contenu numérique, et rien ne se paie dans l'application |
| L'application est-elle réservée à un groupe ? | Oui, aux membres. Si Apple préfère une diffusion non répertoriée, l'application reste accessible par lien : à décider avec le bureau |
| Pourquoi garder des données après la suppression ? | Comptabilité et historique de l'association ; voir la politique de confidentialité |
