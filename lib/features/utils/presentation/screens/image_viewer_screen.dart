import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/design/app_colors.dart' show AppColors;
import '../../../../core/design/app_motion.dart' show AppMotion;
import '../../../../core/design/app_spacing.dart' show AppSpacing;
import '../../../../core/helpers/app_helpers.dart' show AppHelpers;
import '../../../../core/widgets/circle_icon_button.dart' show CircleIconButton;
import '../../../../core/widgets/network_image.dart' show CustomNetworkImage;

const double kDismissDistance = 120;
const double kDismissVelocity = 800;
const double kDoubleTapZoom = 2.5;
const double kMaxZoom = 4;

class ImageViewerArgs {
  final String imageUrl;
  final Object? heroTag;

  const ImageViewerArgs({required this.imageUrl, this.heroTag});
}

/// Opens [imageUrl] full screen. Pass the [heroTag] of the tapped image so it
/// flies into place and back.
void showImageViewer(
  BuildContext context, {
  required String imageUrl,
  Object? heroTag,
}) {
  AppHelpers.goNamed(
    routeName: ImageViewerScreen.routeName,
    context: context,
    extra: ImageViewerArgs(imageUrl: imageUrl, heroTag: heroTag),
  );
}

class ImageViewerScreen extends HookWidget {
  static const routeName = '/image';

  final ImageViewerArgs args;

  const ImageViewerScreen({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    final transform = useTransformationController();
    final zoomed = useListenableSelector(
      transform,
      () => transform.value.getMaxScaleOnAxis() > 1.01,
    );
    final zoomAnimation = useAnimationController(duration: AppMotion.normal);
    final zoomTween = useRef<Matrix4Tween?>(null);
    final tapPosition = useRef(Offset.zero);
    final drag = useState(0.0);
    final dragging = useState(false);

    useEffect(() {
      void tick() {
        final tween = zoomTween.value;
        if (tween == null) return;
        transform.value = tween.transform(
          AppMotion.standard.transform(zoomAnimation.value),
        );
      }

      zoomAnimation.addListener(tick);
      return () => zoomAnimation.removeListener(tick);
    }, [zoomAnimation]);

    void toggleZoom() {
      final point = tapPosition.value;
      final shift = kDoubleTapZoom - 1;
      final end = zoomed
          ? Matrix4.identity()
          : (Matrix4.identity()
              ..translateByDouble(-point.dx * shift, -point.dy * shift, 0, 1)
              ..scaleByDouble(kDoubleTapZoom, kDoubleTapZoom, 1, 1));
      zoomTween.value = Matrix4Tween(begin: transform.value, end: end);
      zoomAnimation.forward(from: 0);
    }

    void endDrag(DragEndDetails details) {
      dragging.value = false;
      final flung =
          details.velocity.pixelsPerSecond.dy.abs() > kDismissVelocity;
      if (drag.value.abs() > kDismissDistance || flung) {
        context.pop();
        return;
      }
      drag.value = 0;
    }

    final fade = (drag.value.abs() / (kDismissDistance * 3)).clamp(0.0, 1.0);
    final chromeVisible = !dragging.value && !zoomed;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.black.withValues(alpha: 1 - fade),
        body: Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                onDoubleTapDown: (details) =>
                    tapPosition.value = details.localPosition,
                onDoubleTap: toggleZoom,
                onVerticalDragStart: zoomed
                    ? null
                    : (_) => dragging.value = true,
                onVerticalDragUpdate: zoomed
                    ? null
                    : (details) => drag.value += details.delta.dy,
                onVerticalDragEnd: zoomed ? null : endDrag,
                child: AnimatedContainer(
                  duration: dragging.value ? Duration.zero : AppMotion.normal,
                  curve: AppMotion.standard,
                  transform: Matrix4.translationValues(0, drag.value, 0),
                  child: InteractiveViewer(
                    transformationController: transform,
                    maxScale: kMaxZoom,
                    panEnabled: zoomed,
                    child: Center(
                      child: Hero(
                        tag: args.heroTag ?? args.imageUrl,
                        child: CustomNetworkImage(
                          imageUrl: args.imageUrl,
                          fit: BoxFit.contain,
                          fallback: const SizedBox.shrink(),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: MediaQuery.paddingOf(context).top + AppSpacing.space2,
              left: AppSpacing.screen,
              child: IgnorePointer(
                ignoring: !chromeVisible,
                child: AnimatedOpacity(
                  opacity: chromeVisible ? 1 : 0,
                  duration: AppMotion.fast,
                  child: CircleIconButton(
                    icon: CupertinoIcons.xmark,
                    onTap: () => context.pop(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
