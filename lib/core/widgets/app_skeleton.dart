import 'package:flutter/widgets.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../design/app_colors.dart' show AppColors;

const _effect = ShimmerEffect(
  baseColor: AppColors.muted,
  highlightColor: AppColors.card,
  duration: Duration(milliseconds: 1400),
);

const _textRadius = TextBoneBorderRadius.fromHeightFactor(0.35);

class AppSkeleton extends StatelessWidget {
  final Widget child;
  final bool enabled;
  final bool sliver;

  const AppSkeleton({super.key, required this.child, this.enabled = true})
    : sliver = false;

  const AppSkeleton.sliver({
    super.key,
    required this.child,
    this.enabled = true,
  }) : sliver = true;

  @override
  Widget build(BuildContext context) {
    // Placeholder rows repeat the same data, so their Hero tags would clash.
    final content = HeroMode(enabled: !enabled, child: child);
    if (sliver) {
      return Skeletonizer.sliver(
        enabled: enabled,
        effect: _effect,
        textBoneBorderRadius: _textRadius,
        child: content,
      );
    }
    return Skeletonizer(
      enabled: enabled,
      effect: _effect,
      textBoneBorderRadius: _textRadius,
      child: content,
    );
  }
}
