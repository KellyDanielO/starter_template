import 'package:flutter/material.dart';

import 'app_typo.dart' show AppTypo;

extension TypoExtension on BuildContext {
  TextStyle get h3 => AppTypo.h3(this);
  TextStyle get subheadline1h3 => AppTypo.subheadline1h3(this);
  TextStyle get bodyMedium => AppTypo.bodyMedium(this);
}
