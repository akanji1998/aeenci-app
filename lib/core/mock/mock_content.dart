// Contenus factices de l'accueil et de la carte (lot 3), conformes au
// contrat v3. Les dates sont calculées par rapport à [now] pour que la
// démonstration reste cohérente quel que soit le jour.

import '../utils/academic_year.dart';
import 'mock_data.dart';

String _iso(DateTime date) => date.toUtc().toIso8601String();

/// Dans [days] jours, à une heure ronde.
String _at(DateTime now, int days, int hour) =>
    _iso(DateTime(now.year, now.month, now.day + days, hour));

String _day(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';

extension MockPersonaContent on MockPersona {
  /// `GET /me/card`. Le `qr_payload` ci-dessous n'est pas signé : le dépôt
  /// mock le remplace par une carte signée avec la clé de test
  /// (`signMockCard`), comme le backend.
  Map<String, Object?> cardJson(DateTime now) => {
    'member_number': meJson['member_number'],
    'full_name': '${meJson['first_names']} ${meJson['last_name']}',
    'photo_url': null,
    'status': meJson['status'],
    'engagement': meJson['engagement'],
    'category': meJson['category'],
    'joined_at': meJson['joined_at'],
    'qr_payload': 'AEENCI1.non-signee.$name',
    'qr_expires_at': _iso(now.add(const Duration(days: 30))),
  };

  /// `GET /me/contributions` : l'année en cours puis la précédente.
  Map<String, Object?> contributionsJson(DateTime now) {
    final current = academicYearOf(now);
    final previous = academicYearOf(DateTime(now.year - 1, now.month));
    return {
      'data': [
        if (this == MockPersona.bureau)
          {
            'year': current,
            'due_amount': 10000,
            'paid_amount': 10000,
            'state': 'paid',
          }
        else
          {
            'year': current,
            'due_amount': 6000,
            'paid_amount': 2000,
            'state': 'partial',
          },
        {
          'year': previous,
          'due_amount': 6000,
          'paid_amount': 6000,
          'state': 'paid',
        },
      ],
    };
  }

  /// `GET /me/payments` : acompte de l'année en cours, année précédente,
  /// droit d'adhésion (repris d'avant la plateforme, sans reçu PDF). Du plus
  /// récent au plus ancien.
  List<Map<String, Object?>> paymentsJson(DateTime now) {
    final current = academicYearOf(now);
    final previous = academicYearOf(DateTime(now.year - 1, now.month));
    final bureau = this == MockPersona.bureau;
    return [
      {
        'id': memberId * 10 + 3,
        'receipt_number': 'REC-${now.year}-${memberId}03',
        'paid_on': _day(now.subtract(const Duration(days: 12))),
        'purpose': 'contribution',
        'contribution_year': current,
        'amount': bureau ? 10000 : 2000,
        'method': 'wave',
        'has_receipt': true,
      },
      {
        'id': memberId * 10 + 2,
        'receipt_number': 'REC-${now.year - 1}-${memberId}02',
        'paid_on': _day(now.subtract(const Duration(days: 300))),
        'purpose': 'contribution',
        'contribution_year': previous,
        'amount': 6000,
        'method': 'orange_money',
        'has_receipt': true,
      },
      {
        'id': memberId * 10 + 1,
        'receipt_number': 'REC-${now.year - 1}-${memberId}01',
        'paid_on': meJson['joined_at'],
        'purpose': 'admission',
        'contribution_year': null,
        'amount': 2000,
        'method': 'cash',
        // Repris d'avant la plateforme : reçu sur papier, pas de PDF.
        'has_receipt': false,
      },
    ];
  }

  /// `GET /me/registrations` : une inscription à venir, une passée.
  Map<String, Object?> registrationsJson(DateTime now) => {
    'data': [
      {
        'id': 6,
        'event': {
          'slug': 'evenement-test-a-venir',
          'type': 'joe',
          'title': 'Journée d\'Orientation et d\'Excellence',
          'starts_at': _at(now, 12, 9),
          'location': 'Salle polyvalente, Abidjan',
        },
        'created_at': _iso(now.subtract(const Duration(days: 3))),
        'can_cancel': true,
      },
      {
        'id': 5,
        'event': {
          'slug': 'evenement-test-passe',
          'type': 'other',
          'title': 'Atelier CV et entretien',
          'starts_at': _iso(now.subtract(const Duration(days: 40))),
          'location': null,
        },
        'created_at': _iso(now.subtract(const Duration(days: 60))),
        'can_cancel': false,
      },
    ],
  };

  /// `GET /me/opportunities/{id}` : quatre offres de test, la plus récente
  /// d'abord, une par façon de postuler (lien, e-mail, via le bureau). La
  /// liste en reprend les champs communs.
  List<Map<String, Object?>> opportunitiesJson(DateTime now) {
    Map<String, Object?> offer({
      required int id,
      required String type,
      required String title,
      required String organization,
      required String applyMethod,
      required Duration receivedAgo,
      String? location,
      Duration? deadlineIn,
      bool seen = false,
      String? applyUrl,
      String? applyEmail,
      String? applyNote,
      String? jobDescriptionUrl,
      Map<String, Object?> matchedOn = const {},
    }) => {
      'id': id,
      'type': type,
      'title': title,
      'organization': organization,
      'location': location,
      'deadline': deadlineIn == null ? null : _day(now.add(deadlineIn)),
      'received_at': _iso(now.subtract(receivedAgo)),
      'seen': seen,
      'interested': false,
      'description':
          'L\'organisation cherche une personne rigoureuse, à l\'aise avec '
          'les outils bureautiques et le travail en équipe.',
      'apply_method': applyMethod,
      'apply_url': applyUrl,
      'apply_email': applyEmail,
      'apply_note': applyNote,
      'job_description_url': jobDescriptionUrl,
      'matched_on': {
        'domains': <String>[],
        'skills': <String>[],
        'cities': <String>[],
        'categories': <String>[],
        'education_levels': <String>[],
        ...matchedOn,
      },
      'cv_shared': false,
    };
    return [
      offer(
        id: 40,
        type: 'job',
        title: 'Assistant administratif',
        organization: 'Organisation Exemple',
        location: 'Abidjan',
        deadlineIn: const Duration(days: 20),
        receivedAgo: const Duration(days: 1),
        applyMethod: 'url',
        applyUrl: 'https://exemple.com/candidature',
        matchedOn: {
          'domains': ['Administration'],
          'cities': ['Abidjan'],
        },
      ),
      offer(
        id: 39,
        type: 'internship',
        title: 'Stage en communication',
        organization: 'Entreprise Exemple',
        receivedAgo: const Duration(days: 4),
        applyMethod: 'email',
        applyEmail: 'recrutement@exemple.com',
        jobDescriptionUrl:
            'https://api.aeenci.com/api/v1/me/opportunities/39/job-description',
        matchedOn: {
          'skills': ['Rédaction'],
          'categories': ['student'],
        },
      ),
      offer(
        id: 38,
        type: 'scholarship',
        title: 'Bourse d\'études',
        organization: 'Fondation Exemple',
        location: 'Bouaké',
        deadlineIn: const Duration(days: 45),
        receivedAgo: const Duration(days: 9),
        seen: true,
        applyMethod: 'via_bureau',
        applyNote: 'Dépose ton dossier au secrétariat du bureau.',
        matchedOn: {
          'education_levels': ['Licence'],
        },
      ),
      offer(
        id: 37,
        type: 'training',
        title: 'Formation en bureautique',
        organization: 'Centre Exemple',
        receivedAgo: const Duration(days: 15),
        seen: true,
        applyMethod: 'url',
        applyUrl: 'https://exemple.com/formation',
      ),
    ];
  }

  /// `GET /me/profile` : le membre n'a pas encore de CV (rappel affiché),
  /// le membre du bureau a un profil complet.
  Map<String, Object?> get professionalProfileJson => this == MockPersona.bureau
      ? {
          'headline': 'Développeur web junior',
          'domain': 'Informatique',
          'city': 'Abidjan',
          'summary': null,
          'skills': ['Laravel', 'Bases de données'],
          'languages': <Object?>[],
          'experiences': <Object?>[],
          'portfolio': <Object?>[],
          'cv_url': 'https://api.aeenci.com/api/v1/me/profile/cv',
          'linkedin_url': null,
          'is_public': false,
          'showcase_status': 'private',
          'consented_at': null,
        }
      : {
          'headline': null,
          'domain': null,
          'city': null,
          'summary': null,
          'skills': <Object?>[],
          'languages': <Object?>[],
          'experiences': <Object?>[],
          'portfolio': <Object?>[],
          'cv_url': null,
          'linkedin_url': null,
          'is_public': false,
          'showcase_status': 'private',
          'consented_at': null,
        };

  /// `GET /me/notifications` : huit notifications, deux non lues, de la
  /// plus récente à la plus ancienne (aujourd'hui, hier, cette semaine,
  /// plus tôt).
  List<Map<String, Object?>> notificationsJson(DateTime now) {
    Map<String, Object?> item(
      int id,
      String category,
      String title,
      String? route,
      Duration ago, {
      bool read = true,
    }) => {
      // Identifiants opaques, comme les UUID du backend.
      'id': '00000000-0000-4000-8000-${id.toString().padLeft(12, '0')}',
      'category': category,
      'title': title,
      'body': 'Texte de test.',
      'route': route,
      'read_at': read
          ? _iso(now.subtract(ago - const Duration(minutes: 5)))
          : null,
      'created_at': _iso(now.subtract(ago)),
    };
    // Heures prises dans la journée en cours, pour rester « aujourd'hui ».
    final sinceMidnight = now.difference(
      DateTime(now.year, now.month, now.day),
    );
    final today = sinceMidnight ~/ 3;
    return [
      item(
        8,
        'events',
        'Notification de test',
        '/evenements/evenement-test-a-venir',
        today,
        read: false,
      ),
      item(
        7,
        'contributions',
        'Notification de test lue',
        '/cotisations',
        today * 2,
      ),
      item(
        6,
        'opportunities',
        'Notification de test',
        '/opportunites/40',
        sinceMidnight + const Duration(hours: 3),
        read: false,
      ),
      item(
        5,
        'news',
        'Les inscriptions à la JOE sont ouvertes',
        '/actualites/actualite-test-1',
        const Duration(days: 3),
      ),
      item(
        4,
        'account',
        'Notification de test lue',
        null,
        const Duration(days: 4),
      ),
      item(3, 'meetings', 'Assemblée de test', null, const Duration(days: 9)),
      item(
        2,
        'announcements',
        'Annonce de test',
        null,
        const Duration(days: 20),
      ),
      item(
        1,
        'account',
        'Profil de test validé',
        '/profil/vitrine',
        const Duration(days: 40),
      ),
    ];
  }
}

/// `GET /meetings/next` : le samedi suivant.
Map<String, Object?> mockNextMeetingJson(DateTime now) {
  final daysToSaturday = (DateTime.saturday - now.weekday) % 7;
  final date = DateTime(
    now.year,
    now.month,
    now.day + (daysToSaturday == 0 ? 7 : daysToSaturday),
  );
  return {
    'data': {'date': _day(date), 'location': 'Salle de réunion, Abidjan'},
  };
}

const _newsTitles = [
  'Les inscriptions à la JOE sont ouvertes',
  'Retour sur l\'assemblée mensuelle',
  'Préparer son CV : nos conseils',
  'Collecte de manuels scolaires',
  'Appel à bénévoles',
  'Tournoi sportif : les résultats',
  'Bienvenue aux nouveaux membres',
];

/// `GET /news` : sept actualités factices, la plus récente d'abord. La
/// première montre le Markdown du corps (titres, listes, liens).
List<Map<String, Object?>> mockNewsJson(DateTime now) => [
  for (var i = 1; i <= 7; i++)
    {
      'id': i,
      'slug': 'actualite-test-$i',
      'title': _newsTitles[i - 1],
      'excerpt': 'Les dernières nouvelles de l\'association.',
      'body': i == 1
          ? '## Intertitre de test\n\n'
                'Paragraphe **de test** avec un mot en *italique* et un '
                '[lien de test](https://aeenci.com).\n\n'
                '- Premier point de test\n'
                '- Second point de test\n\n'
                '<b>Balise HTML de test, affichée telle quelle.</b>'
          : 'Texte **de test**.',
      'image_url': null,
      'published_at': _iso(now.subtract(Duration(days: i * 3))),
    },
];

/// `GET /events?upcoming=1` : un événement de chaque type, dont un aux
/// inscriptions fermées. Le premier correspond à l'inscription factice.
List<Map<String, Object?>> mockUpcomingEventsJson(DateTime now) => [
  {
    'id': 10,
    'slug': 'evenement-test-a-venir',
    'type': 'joe',
    'title': 'Journée d\'Orientation et d\'Excellence',
    'summary': 'Choisir sa filière et rencontrer des aînés.',
    'description':
        'Une journée pour choisir sa filière et rencontrer des aînés.',
    'edition': now.year,
    'starts_at': _at(now, 12, 9),
    'ends_at': _at(now, 12, 16),
    'location': 'Salle polyvalente, Abidjan',
    'audience': 'Ouvert à tous',
    'image_url': null,
    'registration_open': true,
    'attendees_count': null,
  },
  {
    'id': 11,
    'slug': 'journee-emploi-test',
    'type': 'employment_day',
    'title': 'Journée de l\'emploi et de l\'entrepreneuriat',
    'summary': 'Rencontres avec des recruteurs.',
    'description':
        'Échanges avec des recruteurs et conseils pour les candidatures.',
    'edition': now.year,
    'starts_at': _at(now, 20, 10),
    'ends_at': null,
    'location': 'Centre de conférences, Abidjan',
    'audience': 'Membres et partenaires',
    'image_url': null,
    'registration_open': true,
    'attendees_count': null,
  },
  {
    'id': 12,
    'slug': 'impact-test',
    'type': 'impact',
    'title': 'AEENCI Impact',
    'summary': 'Une cohorte de formation pour les membres.',
    'description': 'Le programme de formation de l\'association.',
    'edition': null,
    'starts_at': _at(now, 30, 14),
    'ends_at': null,
    'location': null,
    'audience': null,
    'image_url': null,
    'registration_open': true,
    'attendees_count': null,
  },
  {
    'id': 13,
    'slug': 'evenement-ferme-test',
    'type': 'other',
    'title': 'Tournoi sportif',
    'summary': 'Une journée de sport entre membres.',
    'description': 'Les inscriptions sont fermées.',
    'edition': null,
    'starts_at': _at(now, 8, 15),
    'ends_at': null,
    'location': 'Salle polyvalente, Abidjan',
    'audience': null,
    'image_url': null,
    'registration_open': false,
    'attendees_count': null,
  },
];

/// `GET /me/attendances?months=12` : une assemblée par mois, sauf un mois
/// sans assemblée (case neutre). Du plus ancien au plus récent.
List<Map<String, Object?>> mockAttendancesJson(DateTime now) {
  const pattern = [
    'present',
    'absent',
    'present',
    'excused',
    'present',
    'absent',
    null,
    'present',
    'absent',
    'absent',
    'present',
    'absent',
  ];
  return [
    for (var i = 0; i < 12; i++)
      if (pattern[i] case final String state)
        {
          'date': _day(
            DateTime(
              now.year,
              now.month - 11 + i,
              1,
            ).add(const Duration(days: 14)),
          ),
          'state': state,
        },
  ];
}
