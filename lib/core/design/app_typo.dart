import 'package:flutter/material.dart';

import 'app_fonts.dart' show AppFonts;

class AppTypo {
  static TextStyle h3(BuildContext context) => TextStyle(
    fontSize: 24,
    fontFamily: AppFonts.main,
    fontWeight: FontWeight.w600,
    color: Theme.of(context).colorScheme.onSurface,
  );

  static TextStyle h2(BuildContext context) => TextStyle(
    fontSize: 24,
    fontFamily: AppFonts.main,
    fontWeight: FontWeight.w400,
    color: Theme.of(context).colorScheme.onSurface,
  );

  static TextStyle subheadline1h3(BuildContext context) => TextStyle(
    fontSize: 18,
    fontFamily: AppFonts.main,
    fontWeight: FontWeight.w400,
    color: Theme.of(context).colorScheme.onSurface,
  );

  static TextStyle bodyMedium(BuildContext context) => TextStyle(
    fontSize: 16,
    fontFamily: AppFonts.main,
    fontWeight: FontWeight.w400,
    color: Theme.of(context).colorScheme.onSurface,
  );
}
