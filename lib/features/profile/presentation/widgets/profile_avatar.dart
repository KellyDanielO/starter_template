import 'package:flutter/material.dart';

import '../../../../core/design/app_colors.dart' show AppColors;
import '../../../../core/design/app_typo.dart' show AppTypo;
import '../../../../core/widgets/network_image.dart' show CustomNetworkImage;

class ProfileAvatar extends StatelessWidget {
  final String initials;
  final String imageUrl;
  final double size;

  const ProfileAvatar({
    super.key,
    required this.initials,
    required this.imageUrl,
    this.size = 64,
  });

  @override
  Widget build(BuildContext context) {
    final fallback = Container(
      color: AppColors.accentSoft,
      alignment: Alignment.center,
      child: Text(
        initials,
        style: AppTypo.title3.copyWith(color: AppColors.accent),
      ),
    );
    return ClipOval(
      child: SizedBox.square(
        dimension: size,
        child: imageUrl.isEmpty
            ? fallback
            : CustomNetworkImage(imageUrl: imageUrl, fallback: fallback),
      ),
    );
  }
}
