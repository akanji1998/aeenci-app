import 'package:flutter/material.dart';

import '../app_theme.dart';

enum AppBadgeTone { green, charcoal, yellow, red }

/// Badge en pilule : texte vert ou encre sur un fond teinté.
class AppBadge extends StatelessWidget {
  const AppBadge(this.label, {super.key, this.tone = AppBadgeTone.green});

  final String label;
  final AppBadgeTone tone;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final (foreground, background) = switch (tone) {
      AppBadgeTone.green => (c.green, c.greenSoft),
      AppBadgeTone.charcoal => (c.ink, c.charcoalSoft),
      AppBadgeTone.yellow => (c.ink, c.yellowSoft),
      // Encre : red sur red-soft n'atteint pas 4,5:1.
      AppBadgeTone.red => (c.ink, c.redSoft),
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.space3,
          vertical: AppSpacing.space1,
        ),
        child: Text(
          label,
          style: AppTypography.label.toTextStyle(color: foreground),
        ),
      ),
    );
  }
}
