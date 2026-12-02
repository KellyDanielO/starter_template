import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../design/app_motion.dart' show AppMotion;

class AppPressable extends HookWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double pressedScale;
  final double pressedOpacity;
  final bool haptic;

  const AppPressable({
    super.key,
    required this.child,
    this.onTap,
    this.pressedScale = 0.97,
    this.pressedOpacity = 0.85,
    this.haptic = true,
  });

  @override
  Widget build(BuildContext context) {
    final pressed = useState(false);
    final enabled = onTap != null;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: enabled ? (_) => pressed.value = true : null,
      onTapUp: enabled ? (_) => pressed.value = false : null,
      onTapCancel: enabled ? () => pressed.value = false : null,
      onTap: enabled
          ? () {
              if (haptic) HapticFeedback.selectionClick();
              onTap!();
            }
          : null,
      child: AnimatedScale(
        scale: pressed.value ? pressedScale : 1,
        duration: AppMotion.fast,
        curve: AppMotion.standard,
        child: AnimatedOpacity(
          opacity: pressed.value ? pressedOpacity : 1,
          duration: AppMotion.fast,
          child: child,
        ),
      ),
    );
  }
}
