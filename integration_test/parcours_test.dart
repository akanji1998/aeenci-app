// Parcours principaux de bout en bout, sur un vrai simulateur ou téléphone,
// avec les données factices (sans backend) :
//
//   flutter test integration_test --flavor dev -t lib/main_dev.dart
//
// Les tests en direct contre l'API locale sont dans test/live.
import 'package:aeenci_app/core/cache/cache_store.dart';
import 'package:aeenci_app/core/cache/file_store.dart';
import 'package:aeenci_app/core/mock/mock_behavior.dart';
import 'package:aeenci_app/core/mock/mock_card_signer.dart';
import 'package:aeenci_app/core/mock/mock_data.dart';
import 'package:aeenci_app/core/utils/academic_year.dart';
import 'package:aeenci_app/core/utils/device_services.dart';
import 'package:aeenci_app/features/events/presentation/widgets/event_card.dart';
import 'package:aeenci_app/features/scan/presentation/scan_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../test/helpers/fake_device_services.dart';
import '../test/helpers/pump_aeenci.dart';

Future<void> tab(WidgetTester tester, String label) async {
  await tester.tap(
    find.descendant(of: find.byType(NavigationBar), matching: find.text(label)),
  );
  await tester.pumpAndSettle();
}

Future<void> scrollTo(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(
    finder,
    250,
    scrollable: find.byType(Scrollable).hitTestable().first,
  );
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
}

Future<void> tapText(WidgetTester tester, String text) async {
  await scrollTo(tester, find.text(text));
  await tester.tap(find.text(text).first);
  await tester.pumpAndSettle();
}

/// La vérification Ed25519 et les envois sont asynchrones pour de vrai.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 5; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 30)),
    );
    await tester.pumpAndSettle();
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('membre : connexion, carte, inscription, reçu, opportunité', (
    tester,
  ) async {
    final device = FakeDeviceServices();
    await pumpAeenci(
      tester,
      files: MemoryFileStore(),
      overrides: [deviceServicesProvider.overrideWithValue(device)],
    );

    // Connexion (comptes de démonstration, dev + mocks).
    await signInAs(tester, 'Membre');
    expect(find.text('Bonjour Ada'), findsOneWidget);

    // Carte de membre : QR code tel que reçu.
    await tab(tester, 'Carte');
    expect(find.byType(QrImageView), findsOneWidget);

    // Inscription à un événement.
    await tab(tester, 'Événements');
    const title = 'Journée de l\'emploi et de l\'entrepreneuriat';
    await scrollTo(tester, find.text(title));
    final eventCard = find.ancestor(
      of: find.text(title),
      matching: find.byType(EventCard),
    );
    await tester.tap(
      find.descendant(of: eventCard, matching: find.text('S\'inscrire')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Inscription enregistrée.'), findsOneWidget);

    // Reçu d'un paiement, ouvert.
    await tab(tester, 'Cotisations');
    final year = academicYearOf(DateTime.now());
    final receipt = find.bySemanticsLabel(RegExp('^Reçu : Cotisation $year'));
    final semantics = tester.ensureSemantics();
    await scrollTo(tester, receipt);
    await tester.tap(receipt);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ouvrir le PDF'));
    await tester.pumpAndSettle();
    expect(device.openedFiles, hasLength(1));
    await tester.tap(find.text('Fermer'));
    await tester.pumpAndSettle();
    semantics.dispose();

    // Opportunité : depuis l'accueil, intérêt sans CV.
    await tab(tester, 'Accueil');
    await tapText(tester, 'Opportunités pour toi');
    await tapText(tester, 'Assistant administratif');
    await tapText(tester, 'Je suis intéressée');
    await tester.tap(find.text('Confirmer'));
    await tester.pumpAndSettle();
    await scrollTo(tester, find.text('Le bureau sait que tu es intéressée ✓'));
  });

  testWidgets('carte hors connexion après un premier affichage', (
    tester,
  ) async {
    final cache = MemoryCacheStore();
    await pumpAeenci(tester, token: MockPersona.member.token, cache: cache);
    await tab(tester, 'Carte');
    expect(find.byType(QrImageView), findsOneWidget);

    // Relance de l'application, en mode avion : même cache.
    await tester.pumpWidget(const SizedBox());
    await pumpAeenci(
      tester,
      token: MockPersona.member.token,
      cache: cache,
      behavior: const MockBehavior(
        latency: Duration.zero,
        failure: MockFailure.network,
        failOnce: false,
      ),
    );
    await tab(tester, 'Carte');
    expect(find.text('TEST-0001'), findsOneWidget);
    expect(find.byType(QrImageView), findsOneWidget);
    expect(find.text('Disponible hors connexion'), findsOneWidget);
  });

  testWidgets('bureau : scan d\'une carte à l\'assemblée du jour', (
    tester,
  ) async {
    ValueChanged<String>? onCode;
    await pumpAeenci(
      tester,
      token: MockPersona.bureau.token,
      overrides: [
        scannerViewProvider.overrideWithValue((context, code) {
          onCode = code;
          return const SizedBox.expand();
        }),
      ],
    );
    await tapText(tester, 'Scanner les présences');
    await settle(tester);
    expect(find.text('3 présences enregistrées'), findsOneWidget);

    final now = DateTime.now();
    onCode!(
      await signMockCard(
        memberId: MockPersona.member.meJson['id']! as int,
        memberNumber: MockPersona.member.meJson['member_number']! as String,
        issuedAt: now,
        expiresAt: now.add(const Duration(days: 30)),
      ),
    );
    await settle(tester);
    expect(find.text('Présence enregistrée'), findsOneWidget);
    expect(find.text('4 présences enregistrées'), findsOneWidget);
  });
}
