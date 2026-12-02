import 'package:flutter/cupertino.dart';

import '../design/app_colors.dart' show AppColors;
import '../design/app_motion.dart' show AppMotion;
import '../design/app_typo.dart' show AppTypo;

class FieldErrorText extends StatelessWidget {
  final String? error;
  final EdgeInsetsGeometry padding;

  const FieldErrorText({
    super.key,
    required this.error,
    this.padding = const EdgeInsets.only(top: 8),
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: AppMotion.normal,
      curve: AppMotion.standard,
      alignment: Alignment.topLeft,
      child: error == null
          ? const SizedBox(width: double.infinity)
          : Padding(
              padding: padding,
              child: Row(
                spacing: 6,
                children: [
                  const Icon(
                    CupertinoIcons.exclamationmark_circle_fill,
                    size: 14,
                    color: AppColors.destructive,
                  ),
                  Expanded(
                    child: Text(
                      error!,
                      style: AppTypo.footnote.copyWith(
                        color: AppColors.destructive,
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
