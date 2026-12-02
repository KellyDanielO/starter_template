import 'package:flutter/cupertino.dart';

import '../design/app_colors.dart' show AppColors;
import '../design/app_spacing.dart' show AppSpacing;
import '../design/app_typo.dart' show AppTypo;
import 'icon_tile.dart' show IconTile;
import 'pressable.dart' show AppPressable;

/// One row of a settings-style list.
class MenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool destructive;

  const MenuTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.destructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = destructive ? AppColors.destructive : AppColors.foreground;
    return AppPressable(
      onTap: onTap,
      pressedScale: 1,
      pressedOpacity: 0.6,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.space3),
        child: Row(
          spacing: AppSpacing.space3,
          children: [
            IconTile(
              icon: icon,
              size: 40,
              background: destructive
                  ? AppColors.destructiveSoft
                  : AppColors.muted,
              foreground: color,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text(title, style: AppTypo.bodyMedium.copyWith(color: color)),
                  if (subtitle != null)
                    Text(subtitle!, style: AppTypo.footnote),
                ],
              ),
            ),
            trailing ??
                (onTap == null || destructive
                    ? const SizedBox.shrink()
                    : const Icon(
                        CupertinoIcons.chevron_forward,
                        size: 18,
                        color: AppColors.subtleForeground,
                      )),
          ],
        ),
      ),
    );
  }
}
