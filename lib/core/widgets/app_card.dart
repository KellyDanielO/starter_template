import 'package:flutter/material.dart';

import '../design/app_colors.dart' show AppColors;
import '../design/app_radius.dart' show AppRadius;
import 'pressable.dart' show AppPressable;

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double? width;
  final VoidCallback? onTap;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.width,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      width: width,
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: AppRadius.lgRadius,
        border: Border.all(color: AppColors.border),
      ),
      child: child,
    );

    if (onTap == null) return card;
    return AppPressable(onTap: onTap, pressedScale: 0.98, child: card);
  }
}
