import 'package:flutter/widgets.dart';
import 'package:toastification/toastification.dart';

import '../design/app_colors.dart' show AppColors;
import '../design/app_typo.dart' show AppTypo;

void alertDialog({required String message, bool isError = true}) {
  toastification.dismissAll(delayForAnimation: true);

  toastification.show(
    description: Text(message, style: AppTypo.headline),
    boxShadow: const [],
    backgroundColor: AppColors.card,
    primaryColor: isError ? AppColors.destructive : AppColors.success,
    style: .minimal,
    type: !isError ? ToastificationType.success : ToastificationType.error,
    autoCloseDuration: const Duration(seconds: 3),
  );
}
