import 'package:flutter/widgets.dart';

import '../design/app_colors.dart' show AppColors;
import 'pressable.dart' show AppPressable;

/// A round icon button with its own backdrop, for controls that sit on top of
/// photos where a bare icon would disappear.
class CircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final Color color;
  final double size;

  const CircleIconButton({
    super.key,
    required this.icon,
    this.onTap,
    this.color = AppColors.foreground,
    this.size = 40,
  });

  @override
  Widget build(BuildContext context) {
    return AppPressable(
      onTap: onTap,
      pressedScale: 0.9,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: AppColors.card.withValues(alpha: 0.9),
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.border, width: 0.5),
        ),
        child: Icon(icon, size: size * 0.5, color: color),
      ),
    );
  }
}
