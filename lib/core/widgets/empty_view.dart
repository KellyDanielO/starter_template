import 'package:flutter/cupertino.dart';

import '../design/app_colors.dart' show AppColors;
import '../design/app_spacing.dart' show AppSpacing;
import '../design/app_typo.dart' show AppTypo;
import 'icon_tile.dart' show IconTile;

class EmptyView extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final Widget? action;
  final bool compact;

  const EmptyView({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.action,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(
          compact ? AppSpacing.space6 : AppSpacing.space8,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconTile(
              icon: icon,
              size: compact ? 44 : 56,
              background: AppColors.muted,
              foreground: AppColors.mutedForeground,
            ),
            const SizedBox(height: AppSpacing.space4),
            Text(title, style: AppTypo.headline, textAlign: TextAlign.center),
            const SizedBox(height: AppSpacing.space1),
            Text(
              message,
              style: AppTypo.callout.copyWith(color: AppColors.mutedForeground),
              textAlign: TextAlign.center,
            ),
            if (action != null) ...[
              const SizedBox(height: AppSpacing.space5),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}
