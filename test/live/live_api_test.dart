// Vérifie les dépôts et les modèles de l'application contre la VRAIE API
// (backend local et ses données de démonstration). Ignoré sans adresse :
//
//   flutter test test/live --dart-define=LIVE_API=http://localhost:8000/api/v1
//
// Quelques écritures sur la base locale : inscription puis annulation,
// intérêt puis retrait, présence scannée (non réversible par l'API).
@Tags(['live'])
library;

import 'package:aeenci_app/core/api/api_client.dart';
import 'package:aeenci_app/core/api/api_exception.dart';
import 'package:aeenci_app/core/api/token_store.dart';
import 'package:aeenci_app/features/app_config/data/app_config_repository.dart';
import 'package:aeenci_app/features/auth/data/auth_repository.dart';
import 'package:aeenci_app/features/auth/data/membership_repository.dart';
import 'package:aeenci_app/features/card/data/card_repository.dart';
import 'package:aeenci_app/features/contributions/data/contact_repository.dart';
import 'package:aeenci_app/features/contributions/data/contributions_repository.dart';
import 'package:aeenci_app/features/events/data/events_repository.dart';
import 'package:aeenci_app/features/news/data/news_repository.dart';
import 'package:aeenci_app/features/notifications/data/notifications_repository.dart';
import 'package:aeenci_app/features/opportunities/data/opportunities_repository.dart';
import 'package:aeenci_app/features/profile/data/profile_repository.dart';
import 'package:aeenci_app/features/scan/data/attendance_repository.dart';
import 'package:aeenci_app/features/scan/domain/attendance_scan.dart';
import 'package:aeenci_app/features/scan/domain/card_verifier.dart';
import 'package:flutter_test/flutter_test.dart';

const _base = String.fromEnvironment('LIVE_API');
const _password = 'password';

/// Un compte de démonstration connecté, avec son client.
class _Session {
  _Session._(this.api, this.tokens);

  final ApiClient api;
  final MemoryTokenStore tokens;

  static Future<_Session> signIn(String email) async {
    final tokens = MemoryTokenStore();
    final api = ApiClient(baseUrl: _base, tokens: tokens);
    final session = await ApiAuthRepository(
      api,
    ).login(email: email, password: _password, deviceName: 'Tests en direct');
    await tokens.write(session.token);
    return _Session._(api, tokens);
  }

  Future<void> close() async {
    try {
      await ApiAuthRepository(api).logout();
    } on ApiException {
      // Jeton déjà révoqué.
    }
    api.dispose();
  }
}

void main() {
  if (_base.isEmpty) {
    test('API locale : ignoré sans --dart-define=LIVE_API', () {}, skip: true);
    return;
  }

  final public = ApiClient(baseUrl: _base, tokens: MemoryTokenStore());
  late String cardKey;

  test('configuration (/app/config)', () async {
    final config = await ApiAppConfigRepository(public).fetchConfig();
    cardKey = config.cardPublicKey;
    expect(CardVerifier(cardKey).hasKey, isTrue);
  });

  test('actualités : liste, détail, 404', () async {
    final repo = ApiNewsRepository(public);
    final page = await repo.fetchPage();
    expect(page.items, isNotEmpty);
    final news = await repo.fetchBySlug(page.items.first.slug);
    expect(news.body, isNotEmpty);
    await expectLater(
      repo.fetchBySlug('inexistante-pour-le-test'),
      throwsA(isA<NotFoundException>()),
    );
  });

  group('membre (membre@aeenci.test)', () {
    late _Session s;
    setUpAll(() async => s = await _Session.signIn('membre@aeenci.test'));
    tearDownAll(() => s.close());

    test('fiche, parcours, profil pro, niveaux', () async {
      final repo = ApiProfileRepository(s.api);
      final me = await repo.fetchMe();
      expect(me.isAdmitted, isTrue);
      await repo.fetchEducations();
      expect(await repo.fetchEducationLevels(), isNotEmpty);
      await repo.fetchProfessionalProfile();
    });

    test('carte : QR code signé, vérifié avec card_public_key', () async {
      final card = await ApiCardRepository(s.api).fetchCard();
      final check = await CardVerifier(
        cardKey,
      ).verify(card.qrPayload, now: DateTime.now());
      expect(check, isA<CardValid>());
    });

    test('cotisations, paiements, reçu, encart « Comment payer ? »', () async {
      final repo = ApiContributionsRepository(s.api);
      expect(await repo.fetchContributions(), isNotEmpty);
      final payments = await repo.fetchPayments();
      if (payments.items.isNotEmpty) {
        final pdf = await repo.downloadReceipt(payments.items.first.id);
        expect(String.fromCharCodes(pdf.take(4)), '%PDF');
      }
      await ApiContactRepository(s.api).fetchContact();
    });

    test('événements : liste, détail, inscription puis annulation', () async {
      final repo = ApiEventsRepository(s.api);
      final events = await repo.fetchUpcomingEvents();
      expect(events, isNotEmpty);
      await repo.fetchEvent(events.first.slug);
      await repo.fetchAttendances();
      await repo.fetchNextMeeting();
      final mine = await repo.fetchRegistrations();
      final open = events.where(
        (e) => e.registrationOpen && !mine.any((r) => r.event.slug == e.slug),
      );
      if (open.isNotEmpty) {
        final registration = await repo.register(open.first.slug);
        await repo.cancel(registration.id);
      }
    });

    test('notifications et réglages', () async {
      final repo = ApiNotificationsRepository(s.api);
      await repo.fetchPage();
      final prefs = await repo.fetchPreferences();
      expect(prefs, isNotEmpty);
    });

    test('opportunités : liste, détail, intérêt puis retrait', () async {
      final repo = ApiOpportunitiesRepository(s.api);
      final page = await repo.fetchPage();
      if (page.items.isEmpty) return;
      final detail = await repo.fetchDetail(page.items.first.id);
      expect(detail.seen, isTrue);
      if (!detail.interested) {
        await repo.expressInterest(detail.id, shareCv: false);
        await repo.withdrawInterest(detail.id);
      }
    });

    test('scan refusé sans attendance.scan (403)', () async {
      await expectLater(
        ApiAttendanceRepository(s.api).fetchMeetings(),
        throwsA(isA<ForbiddenException>()),
      );
    });
  });

  group('candidat (candidat@aeenci.test)', () {
    late _Session s;
    setUpAll(() async => s = await _Session.signIn('candidat@aeenci.test'));
    tearDownAll(() => s.close());

    test('suivi de l\'adhésion et barème', () async {
      final repo = ApiMembershipRepository(s.api);
      await repo.fetchApplication();
      await repo.fetchFees();
      final me = await ApiProfileRepository(s.api).fetchMe();
      expect(me.isAdmitted, isFalse);
    });
  });

  group('bureau (secretaire@aeenci.test)', () {
    late _Session s;
    setUpAll(() async => s = await _Session.signIn('secretaire@aeenci.test'));
    tearDownAll(() => s.close());

    test('fiche de membre et permission attendance.scan', () async {
      try {
        final me = await ApiProfileRepository(s.api).fetchMe();
        expect(me.can('attendance.scan'), isTrue);
      } on NotFoundException {
        // Écart connu (lot 10) : les comptes du bureau des données de
        // démonstration n'ont pas de fiche de membre ; l'application, qui
        // exige une fiche, ne peut pas les ouvrir.
        markTestSkipped(
          'Compte du bureau sans fiche de membre (member_id nul).',
        );
      }
    });

    test('assemblées du jour et envoi groupé d\'un scan', () async {
      final repo = ApiAttendanceRepository(s.api);
      final meetings = await repo.fetchMeetings();
      if (meetings.isEmpty) {
        markTestSkipped('Aucune assemblée aujourd\'hui ni hier en local.');
        return;
      }
      final member = await _Session.signIn('membre@aeenci.test');
      final card = await ApiCardRepository(member.api).fetchCard();
      await member.close();
      final results = await repo.sendScans(
        ScanBatch(
          meetingId: meetings.first.id,
          scans: [
            Scan(qrPayload: card.qrPayload, scannedAt: DateTime.now().toUtc()),
            Scan(
              qrPayload: 'AEENCI1.faux.faux',
              scannedAt: DateTime.now().toUtc(),
            ),
          ],
        ),
      );
      expect(results, hasLength(2));
      expect(results.last.outcome.name, 'invalid');
    });
  });
}
