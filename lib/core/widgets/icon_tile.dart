import 'package:flutter/material.dart';

import '../design/app_colors.dart' show AppColors;

class IconTile extends StatelessWidget {
  final IconData icon;
  final double size;
  final Color background;
  final Color foreground;

  const IconTile({
    super.key,
    required this.icon,
    this.size = 48,
    this.background = AppColors.accentSoft,
    this.foreground = AppColors.primary,
  });

  const IconTile.filled({
    super.key,
    required this.icon,
    this.size = 48,
    this.background = AppColors.primary,
    this.foreground = AppColors.primaryForeground,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: Icon(icon, size: size * 0.46, color: foreground),
    );
  }
}
