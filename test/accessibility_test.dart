import 'package:aeenci_app/app/router/app_router.dart';
import 'package:aeenci_app/app/theme_mode_controller.dart';
import 'package:aeenci_app/core/mock/mock_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/pump_aeenci.dart';

/// Écrans principaux, avec le compte qui les voit.
const _screens = <(String, MockPersona?)>[
  ('/connexion', null),
  ('/accueil', MockPersona.member),
  ('/carte', MockPersona.member),
  ('/evenements', MockPersona.member),
  ('/cotisations', MockPersona.member),
  ('/profil', MockPersona.member),
  ('/profil/fiche', MockPersona.member),
  ('/profil/pro', MockPersona.member),
  ('/notifications', MockPersona.member),
  ('/actualites', MockPersona.member),
  ('/opportunites', MockPersona.member),
  ('/opportunites/40', MockPersona.member),
  ('/adhesion/suivi', MockPersona.candidate),
];

void main() {
  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    for (final (path, persona) in _screens) {
      testWidgets('$path (${mode.name}) : cibles, libellés, contraste', (
        tester,
      ) async {
        final semantics = tester.ensureSemantics();
        final container = await pumpAeenci(tester, token: persona?.token);
        container.read(themeModeControllerProvider.notifier).select(mode);
        container.read(appRouterProvider).go(path);
        await tester.pumpAndSettle();

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        semantics.dispose();
      });
    }
  }
}
