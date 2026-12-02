import 'package:flutter/material.dart';

import 'app_colors.dart' show AppColors;
import 'app_fonts.dart' show AppFonts;

class AppTypo {
  const AppTypo._();

  static const TextStyle largeTitle = TextStyle(
    fontFamily: AppFonts.main,
    fontSize: 32,
    fontWeight: FontWeight.w600,
    height: 1.15,
    color: AppColors.foreground,
  );

  static const TextStyle title1 = TextStyle(
    fontFamily: AppFonts.main,
    fontSize: 28,
    fontWeight: FontWeight.w600,
    height: 1.2,
    color: AppColors.foreground,
  );

  static const TextStyle title2 = TextStyle(
    fontFamily: AppFonts.main,
    fontSize: 22,
    fontWeight: FontWeight.w600,
    height: 1.25,
    color: AppColors.foreground,
  );

  static const TextStyle title3 = TextStyle(
    fontFamily: AppFonts.main,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColors.foreground,
  );

  static const TextStyle headline = TextStyle(
    fontFamily: AppFonts.main,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.35,
    color: AppColors.foreground,
  );

  static const TextStyle body = TextStyle(
    fontFamily: AppFonts.main,
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 1.45,
    color: AppColors.foreground,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: AppFonts.main,
    fontSize: 15,
    fontWeight: FontWeight.w500,
    height: 1.45,
    color: AppColors.foreground,
  );

  static const TextStyle callout = TextStyle(
    fontFamily: AppFonts.main,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: AppColors.foreground,
  );

  static const TextStyle subhead = TextStyle(
    fontFamily: AppFonts.main,
    fontSize: 13,
    fontWeight: FontWeight.w500,
    height: 1.35,
    color: AppColors.foreground,
  );

  static const TextStyle footnote = TextStyle(
    fontFamily: AppFonts.main,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.35,
    color: AppColors.mutedForeground,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: AppFonts.main,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 1.3,
    letterSpacing: 0.1,
    color: AppColors.mutedForeground,
  );

  static const TextStyle button = TextStyle(
    fontFamily: AppFonts.main,
    fontSize: 15,
    fontWeight: FontWeight.w600,
    height: 1.2,
    color: AppColors.foreground,
  );

  static const TextStyle amount = TextStyle(
    fontFamily: AppFonts.main,
    fontSize: 30,
    fontWeight: FontWeight.w700,
    height: 1.1,
    color: AppColors.foreground,
    fontFeatures: [FontFeature.tabularFigures()],
  );
}
