import 'package:flutter/material.dart';

import 'app_colors.dart' show AppColors;
import 'app_typo.dart' show AppTypo;

extension TypoExtension on BuildContext {
  TextStyle get largeTitle => AppTypo.largeTitle;
  TextStyle get title1 => AppTypo.title1;
  TextStyle get title2 => AppTypo.title2;
  TextStyle get title3 => AppTypo.title3;
  TextStyle get headline => AppTypo.headline;
  TextStyle get body => AppTypo.body;
  TextStyle get bodyMedium => AppTypo.bodyMedium;
  TextStyle get callout => AppTypo.callout;
  TextStyle get subhead => AppTypo.subhead;
  TextStyle get footnote => AppTypo.footnote;
  TextStyle get caption => AppTypo.caption;
  TextStyle get button => AppTypo.button;
  TextStyle get amount => AppTypo.amount;
}

extension TextStyleExtension on TextStyle {
  TextStyle get muted => copyWith(color: AppColors.mutedForeground);
  TextStyle get subtle => copyWith(color: AppColors.subtleForeground);
  TextStyle get primary => copyWith(color: AppColors.primary);
  TextStyle get onPrimary => copyWith(color: AppColors.primaryForeground);
  TextStyle get accent => copyWith(color: AppColors.accent);
  TextStyle get destructive => copyWith(color: AppColors.destructive);
  TextStyle get medium => copyWith(fontWeight: FontWeight.w500);
  TextStyle get semibold => copyWith(fontWeight: FontWeight.w600);
  TextStyle get bold => copyWith(fontWeight: FontWeight.w700);
  TextStyle withColor(Color color) => copyWith(color: color);
}

extension HexColorExtension on String {
  Color get toHexColor {
    final buffer = StringBuffer();
    if (length == 6 || length == 7) buffer.write('ff');
    buffer.write(replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }
}

extension SpacingExtension on num {
  SizedBox get wSpacing => SizedBox(width: toDouble());
  SizedBox get hSpacing => SizedBox(height: toDouble());
}

extension KeyboardExtension on Widget {
  /// Closes the keyboard when the user taps outside a text field. Every
  /// screen with a text field wraps its Scaffold in this.
  Widget get dismissKeyboardOnTap => GestureDetector(
    onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
    child: this,
  );
}
