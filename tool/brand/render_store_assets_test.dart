// Compose les images de la fiche Google Play à partir des captures de
// docs/publication/captures/app-store :
//
//   flutter test tool/brand/render_store_assets_test.dart
//
// Les captures passent sur un fond de la charte, au format 1080 × 1920, sans
// la barre d'état de l'iPhone. Convertir ensuite les PNG en JPEG : voir
// docs/publication/captures.md.

import 'dart:io';
import 'dart:ui' as ui;

import 'package:aeenci_app/core/design/tokens.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

const _captures = 'docs/publication/captures/app-store';
const _out = 'docs/publication/captures/google-play';

/// Barre d'état de l'iPhone, en pixels de la capture (62 points × 3).
const _statusBar = 186.0;

const _captions = {
  '1-carte': 'Ta carte de membre,\nmême sans connexion',
  '2-accueil': 'Tout l\'essentiel\nd\'un coup d\'œil',
  '3-evenements': 'Inscris-toi\nen un geste',
  '4-cotisations': 'Tes cotisations\net tes reçus',
  '5-opportunites': 'Des opportunités\nselon ton profil',
  '6-profil-pro': 'Ton parcours et\ntes compétences',
};

Future<void> _loadFont(String family, List<String> files) {
  final loader = FontLoader(family);
  for (final file in files) {
    loader.addFont(rootBundle.load('assets/fonts/$file.ttf'));
  }
  return loader.load();
}

void main() {
  testWidgets('images de la fiche Google Play', (tester) async {
    const colors = AppColors.light;
    tester.view
      ..physicalSize = const Size(1200, 2000)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.runAsync(() async {
      await _loadFont(AppFontFamilies.display, [
        'BricolageGrotesque-Bold',
        'BricolageGrotesque-ExtraBold',
      ]);
      await _loadFont(AppFontFamilies.sans, ['PlusJakartaSans-Medium']);
    });

    Future<void> render(String name, Size size, Widget child) async {
      final key = GlobalKey();
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Align(
            alignment: Alignment.topLeft,
            child: RepaintBoundary(
              key: key,
              child: SizedBox.fromSize(
                size: size,
                child: ColoredBox(color: colors.green, child: child),
              ),
            ),
          ),
        ),
      );
      // Chargement et décodage asynchrones du SVG.
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)),
      );
      await tester.pump();
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final bytes = await tester.runAsync(() async {
        final image = await boundary.toImage();
        final data = await image.toByteData(format: ui.ImageByteFormat.png);
        return data!.buffer.asUint8List();
      });
      File('$_out/$name.png')
        ..createSync(recursive: true)
        ..writeAsBytesSync(bytes!);
    }

    for (final MapEntry(key: name, value: caption) in _captions.entries) {
      final image = await tester.runAsync(() async {
        final codec = await ui.instantiateImageCodec(
          File('$_captures/$name.jpg').readAsBytesSync(),
        );
        return (await codec.getNextFrame()).image;
      });
      const width = 760.0;
      final scale = width / image!.width;
      await render(
        name,
        const Size(1080, 1920),
        Column(
          children: [
            SizedBox(
              height: 310,
              child: Center(
                child: Text(
                  caption,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: AppFontFamilies.display,
                    fontWeight: FontWeight.w700,
                    fontSize: 76,
                    height: 1.15,
                    color: colors.onGreen,
                  ),
                ),
              ),
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(44),
              child: SizedBox(
                width: width,
                height: (image.height - _statusBar) * scale,
                child: FittedBox(
                  fit: BoxFit.fitWidth,
                  alignment: Alignment.bottomCenter,
                  clipBehavior: Clip.hardEdge,
                  child: RawImage(
                    image: image,
                    filterQuality: FilterQuality.high,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    await render(
      'presentation',
      const Size(1024, 500),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(32),
            ),
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: SvgPicture.asset(
                'assets/logos/aeenci-logo.svg',
                width: 330,
              ),
            ),
          ),
          const SizedBox(width: 56),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'AEENCI',
                style: TextStyle(
                  fontFamily: AppFontFamilies.display,
                  fontWeight: FontWeight.w800,
                  fontSize: 104,
                  height: 1.1,
                  color: colors.onGreen,
                ),
              ),
              Text(
                'Knowledge is Power',
                style: TextStyle(
                  fontFamily: AppFontFamilies.sans,
                  fontWeight: FontWeight.w500,
                  fontSize: 38,
                  color: colors.onGreen,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  });
}
