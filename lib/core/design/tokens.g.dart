// GENERATED CODE - DO NOT MODIFY BY HAND.
// Source : docs/design/tokens.json.
// Régénérer avec `dart run tool/generate_theme.dart`.

import 'package:flutter/material.dart';

/// Les couleurs du design system, pour le thème clair ou sombre.
///
/// Accès dans un widget : `context.colors.green`.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.surface,
    required this.surfaceRaised,
    required this.line,
    required this.ink,
    required this.inkMuted,
    required this.green,
    required this.onGreen,
    required this.greenBright,
    required this.greenSoft,
    required this.charcoal,
    required this.onCharcoal,
    required this.charcoalSoft,
    required this.yellow,
    required this.onYellow,
    required this.yellowSoft,
    required this.red,
    required this.redSoft,
    required this.link,
    required this.focus,
    required this.danger,
  });

  /// Fond de page.
  final Color surface;

  /// Cartes, menus, formulaires posés sur surface.
  final Color surfaceRaised;

  /// Filets, séparateurs, bordures de champs au repos.
  final Color line;

  /// Anthracite de la charte. Texte principal et titres, sur surface, surface-raised et les fonds teintés.
  final Color ink;

  /// Texte secondaire, métadonnées, légendes, sur surface et surface-raised.
  final Color inkMuted;

  /// Vert foncé de la charte, couleur principale : boutons principaux, liens, grands blocs, petit texte de marque. En texte, sur surface, surface-raised ou un fond teinté.
  final Color green;

  /// Texte et icônes posés sur un aplat green (libellé du bouton principal).
  final Color onGreen;

  /// Vert vif de la charte, en accent : mot fort d'un grand titre, chiffres clés, icônes, aplats sans texte, rubans du symbole. Jamais en petit texte ni sous un petit texte : le contraste n'est que de 3:1 environ.
  final Color greenBright;

  /// Fond teinté de sections et de badges, derrière un texte green ou ink.
  final Color greenSoft;

  /// Anthracite de la charte, en aplat : bandeaux, bouton secondaire, badges pleins. Pour le texte, utiliser ink.
  final Color charcoal;

  /// Texte posé sur un aplat charcoal.
  final Color onCharcoal;

  /// Fond neutre teinté derrière un texte ink ou green (encarts, étiquettes de catégorie).
  final Color charcoalSoft;

  /// Jaune de la charte, accent rare : rang d'un lauréat, bouton sur un bandeau charcoal, repère. Jamais en texte sur fond clair.
  final Color yellow;

  /// Texte et icônes posés sur un aplat yellow.
  final Color onYellow;

  /// Fond teinté chaud derrière un texte ink.
  final Color yellowSoft;

  /// Hors charte, réservé aux erreurs, refus et retards. Jamais décoratif.
  final Color red;

  /// Fond des alertes d'erreur et des badges de refus, derrière un texte ink.
  final Color redSoft;

  /// Liens : alias de green.
  final Color link;

  /// Anneau de focus clavier, 2px, sur tous les éléments interactifs.
  final Color focus;

  /// Erreurs de formulaire et actions destructrices.
  final Color danger;

  static const light = AppColors(
    surface: Color(0xFFFAFAF8),
    surfaceRaised: Color(0xFFFFFFFF),
    line: Color(0xFFE2E4E0),
    ink: Color(0xFF353635),
    inkMuted: Color(0xFF5C5E5C),
    green: Color(0xFF004706),
    onGreen: Color(0xFFFFFFFF),
    greenBright: Color(0xFF179D4F),
    greenSoft: Color(0xFFE3F4EA),
    charcoal: Color(0xFF353635),
    onCharcoal: Color(0xFFFFFFFF),
    charcoalSoft: Color(0xFFEDEEEB),
    yellow: Color(0xFFFFB400),
    onYellow: Color(0xFF353635),
    yellowSoft: Color(0xFFFFF1CC),
    red: Color(0xFFD7262E),
    redSoft: Color(0xFFFDE8E8),
    link: Color(0xFF004706),
    focus: Color(0xFF004706),
    danger: Color(0xFFD7262E),
  );

  static const dark = AppColors(
    surface: Color(0xFF0F1713),
    surfaceRaised: Color(0xFF17221C),
    line: Color(0xFF2B3A31),
    ink: Color(0xFFEEF3EF),
    inkMuted: Color(0xFFA7B4AC),
    green: Color(0xFF34C27F),
    onGreen: Color(0xFF08140E),
    greenBright: Color(0xFF2BB469),
    greenSoft: Color(0xFF0F2F20),
    charcoal: Color(0xFF3A3F3C),
    onCharcoal: Color(0xFFFFFFFF),
    charcoalSoft: Color(0xFF252D28),
    yellow: Color(0xFFFFB400),
    onYellow: Color(0xFF1D1E1D),
    yellowSoft: Color(0xFF3A2D0A),
    red: Color(0xFFFF7378),
    redSoft: Color(0xFF3A1214),
    link: Color(0xFF34C27F),
    focus: Color(0xFF34C27F),
    danger: Color(0xFFFF7378),
  );

  @override
  AppColors copyWith({
    Color? surface,
    Color? surfaceRaised,
    Color? line,
    Color? ink,
    Color? inkMuted,
    Color? green,
    Color? onGreen,
    Color? greenBright,
    Color? greenSoft,
    Color? charcoal,
    Color? onCharcoal,
    Color? charcoalSoft,
    Color? yellow,
    Color? onYellow,
    Color? yellowSoft,
    Color? red,
    Color? redSoft,
    Color? link,
    Color? focus,
    Color? danger,
  }) {
    return AppColors(
      surface: surface ?? this.surface,
      surfaceRaised: surfaceRaised ?? this.surfaceRaised,
      line: line ?? this.line,
      ink: ink ?? this.ink,
      inkMuted: inkMuted ?? this.inkMuted,
      green: green ?? this.green,
      onGreen: onGreen ?? this.onGreen,
      greenBright: greenBright ?? this.greenBright,
      greenSoft: greenSoft ?? this.greenSoft,
      charcoal: charcoal ?? this.charcoal,
      onCharcoal: onCharcoal ?? this.onCharcoal,
      charcoalSoft: charcoalSoft ?? this.charcoalSoft,
      yellow: yellow ?? this.yellow,
      onYellow: onYellow ?? this.onYellow,
      yellowSoft: yellowSoft ?? this.yellowSoft,
      red: red ?? this.red,
      redSoft: redSoft ?? this.redSoft,
      link: link ?? this.link,
      focus: focus ?? this.focus,
      danger: danger ?? this.danger,
    );
  }

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) return this;
    return AppColors(
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceRaised: Color.lerp(surfaceRaised, other.surfaceRaised, t)!,
      line: Color.lerp(line, other.line, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      inkMuted: Color.lerp(inkMuted, other.inkMuted, t)!,
      green: Color.lerp(green, other.green, t)!,
      onGreen: Color.lerp(onGreen, other.onGreen, t)!,
      greenBright: Color.lerp(greenBright, other.greenBright, t)!,
      greenSoft: Color.lerp(greenSoft, other.greenSoft, t)!,
      charcoal: Color.lerp(charcoal, other.charcoal, t)!,
      onCharcoal: Color.lerp(onCharcoal, other.onCharcoal, t)!,
      charcoalSoft: Color.lerp(charcoalSoft, other.charcoalSoft, t)!,
      yellow: Color.lerp(yellow, other.yellow, t)!,
      onYellow: Color.lerp(onYellow, other.onYellow, t)!,
      yellowSoft: Color.lerp(yellowSoft, other.yellowSoft, t)!,
      red: Color.lerp(red, other.red, t)!,
      redSoft: Color.lerp(redSoft, other.redSoft, t)!,
      link: Color.lerp(link, other.link, t)!,
      focus: Color.lerp(focus, other.focus, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
    );
  }
}

/// Espacements, grille de 4 px.
abstract final class AppSpacing {
  /// Écart icône–texte, espacements internes très serrés.
  static const double space1 = 4;

  /// Écart entre éléments d'un même groupe (badges, boutons côte à côte).
  static const double space2 = 8;

  /// Padding vertical des boutons et des champs.
  static const double space3 = 12;

  /// Padding des cartes sur mobile, marge latérale de page sur mobile.
  static const double space4 = 16;

  /// Padding des cartes sur grand écran, gouttière de grille.
  static const double space6 = 24;

  /// Écart entre blocs d'une même section.
  static const double space8 = 32;

  /// Écart entre sections sur mobile.
  static const double space12 = 48;

  /// Écart entre sections sur grand écran.
  static const double space20 = 80;
}

/// Rayons des coins.
abstract final class AppRadius {
  /// Champs de formulaire, petites vignettes.
  static const double sm = 8;

  /// Cartes, encarts, images.
  static const double md = 14;

  /// Grands blocs de section, héros, visuels d'événements.
  static const double lg = 24;

  /// Boutons, badges, filtres : la forme ruban, signature de la marque.
  static const double pill = 999;
}

/// Familles de polices, embarquées dans `assets/fonts/`.
abstract final class AppFontFamilies {
  static const String display = 'Bricolage Grotesque';
  static const String sans = 'Plus Jakarta Sans';
}

/// Un style de texte du design system.
@immutable
class AppTextToken {
  const AppTextToken({
    required this.fontFamily,
    required this.fontSize,
    required this.lineHeight,
    required this.fontWeight,
    required this.letterSpacing,
  });

  final String fontFamily;
  final double fontSize;

  /// Interligne en pixels logiques.
  final double lineHeight;
  final FontWeight fontWeight;
  final double letterSpacing;

  TextStyle toTextStyle({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: fontSize,
    height: lineHeight / fontSize,
    fontWeight: fontWeight,
    letterSpacing: letterSpacing,
    color: color,
  );
}

/// Les styles de texte du design system.
abstract final class AppTypography {
  static const displayXl = AppTextToken(
    fontFamily: AppFontFamilies.display,
    fontSize: 56,
    lineHeight: 60,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.12,
  );

  static const display = AppTextToken(
    fontFamily: AppFontFamilies.display,
    fontSize: 40,
    lineHeight: 44,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.6,
  );

  static const h1 = AppTextToken(
    fontFamily: AppFontFamilies.display,
    fontSize: 32,
    lineHeight: 38,
    fontWeight: FontWeight.w700,
    letterSpacing: 0,
  );

  static const h2 = AppTextToken(
    fontFamily: AppFontFamilies.display,
    fontSize: 24,
    lineHeight: 30,
    fontWeight: FontWeight.w700,
    letterSpacing: 0,
  );

  static const h3 = AppTextToken(
    fontFamily: AppFontFamilies.display,
    fontSize: 20,
    lineHeight: 26,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
  );

  static const bodyLg = AppTextToken(
    fontFamily: AppFontFamilies.sans,
    fontSize: 18,
    lineHeight: 28,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );

  static const body = AppTextToken(
    fontFamily: AppFontFamilies.sans,
    fontSize: 16,
    lineHeight: 24,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );

  static const small = AppTextToken(
    fontFamily: AppFontFamilies.sans,
    fontSize: 14,
    lineHeight: 20,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );

  static const label = AppTextToken(
    fontFamily: AppFontFamilies.sans,
    fontSize: 13,
    lineHeight: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.26,
  );
}
