import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Dialog, showDialog;

import '../design/app_colors.dart' show AppColors;
import '../design/app_radius.dart' show AppRadius;
import '../design/app_spacing.dart' show AppSpacing;
import '../design/app_typo.dart' show AppTypo;
import 'buttons.dart' show CustomOutlinedRoundedButton, CustomRoundedButton;
import 'icon_tile.dart' show IconTile;

Future<bool> showConfirmationPopup({
  required BuildContext context,
  required IconData icon,
  required String title,
  required String message,
  required String confirmLabel,
  bool destructive = false,
}) async {
  return await showDialog<bool>(
        context: context,
        builder: (dialogContext) => Dialog(
          elevation: 0,
          backgroundColor: AppColors.card,
          insetPadding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screen,
          ),
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.xlRadius),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.space6),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconTile(
                      icon: icon,
                      background: destructive
                          ? AppColors.destructiveSoft
                          : AppColors.accentSoft,
                      foreground: destructive
                          ? AppColors.destructive
                          : AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.space4),
                  Text(title, style: AppTypo.title2),
                  const SizedBox(height: AppSpacing.space2),
                  Text(
                    message,
                    style: AppTypo.callout.copyWith(
                      color: AppColors.mutedForeground,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.space6),
                  Row(
                    spacing: AppSpacing.space2,
                    children: [
                      Expanded(
                        child: CustomOutlinedRoundedButton(
                          text: 'Cancel',
                          onPressed: () => Navigator.pop(dialogContext, false),
                        ),
                      ),
                      Expanded(
                        child: CustomRoundedButton(
                          text: confirmLabel,
                          btnColor: destructive
                              ? AppColors.destructive
                              : AppColors.primary,
                          onPressed: () => Navigator.pop(dialogContext, true),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ) ??
      false;
}
