import 'package:flutter/material.dart';

import '../design/app_colors.dart' show AppColors;
import '../design/app_radius.dart' show AppRadius;
import '../design/app_typo.dart' show AppTypo;

enum PillTone { neutral, accent, success, warning, destructive }

class StatusPill extends StatelessWidget {
  final String label;
  final PillTone tone;

  const StatusPill({
    super.key,
    required this.label,
    this.tone = PillTone.neutral,
  });

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = switch (tone) {
      PillTone.neutral => (AppColors.muted, AppColors.mutedForeground),
      PillTone.accent => (AppColors.accentSoft, AppColors.accent),
      PillTone.success => (AppColors.successSoft, AppColors.success),
      PillTone.warning => (AppColors.warningSoft, AppColors.warning),
      PillTone.destructive => (
        AppColors.destructiveSoft,
        AppColors.destructive,
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: AppRadius.pillRadius,
      ),
      child: Text(
        label,
        style: AppTypo.footnote.copyWith(
          color: foreground,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
