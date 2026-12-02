import 'package:flutter/widgets.dart';

import '../design/app_colors.dart' show AppColors;
import '../design/app_spacing.dart' show AppSpacing;
import '../design/app_typo.dart' show AppTypo;
import 'app_skeleton.dart' show AppSkeleton;
import 'buttons.dart' show CustomOutlinedRoundedButton;

/// How close to the end of a list, in pixels, the next page starts loading.
const double kLoadMoreThreshold = 800;

/// Calls [onNearEnd] as the user scrolls towards the end of a paged list.
bool loadMoreWhenNearEnd(
  ScrollNotification notification,
  VoidCallback onNearEnd,
) {
  if (notification.metrics.axis == Axis.vertical &&
      notification.metrics.extentAfter < kLoadMoreThreshold) {
    onNearEnd();
  }
  return false;
}

/// The end of a paged list: a skeleton of the next rows while they load, or a
/// retry when they failed. Rows already shown stay put either way.
class LoadMoreFooter extends StatelessWidget {
  final bool isLoading;
  final Object? error;
  final VoidCallback onRetry;
  final Widget skeleton;

  const LoadMoreFooter({
    super.key,
    required this.isLoading,
    required this.error,
    required this.onRetry,
    required this.skeleton,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) return AppSkeleton(child: skeleton);
    if (error == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.space4),
      child: Column(
        spacing: AppSpacing.space3,
        children: [
          Text(
            'Could not load more',
            style: AppTypo.footnote.copyWith(color: AppColors.mutedForeground),
          ),
          CustomOutlinedRoundedButton(
            text: 'Try again',
            width: 160,
            height: 44,
            onPressed: onRetry,
          ),
        ],
      ),
    );
  }
}
