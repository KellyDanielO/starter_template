import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../design/app_colors.dart' show AppColors;

class CustomNetworkImage extends StatelessWidget {
  final String? imageUrl;
  final BoxFit? fit;
  final double? width;
  final double? height;
  final Widget? fallback;

  const CustomNetworkImage({
    super.key,
    required this.imageUrl,
    this.fit,
    this.width,
    this.height,
    this.fallback,
  });

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl ?? '',
      fit: fit ?? BoxFit.cover,
      fadeInDuration: const Duration(milliseconds: 500),
      fadeInCurve: Curves.easeIn,
      width: width,
      height: height,
      placeholder: (context, url) =>
          fallback ??
          Container(decoration: BoxDecoration(color: AppColors.muted)),
      errorWidget: (context, url, error) =>
          fallback ??
          Container(decoration: BoxDecoration(color: AppColors.muted)),
    );
  }
}
