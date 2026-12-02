import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../design/app_colors.dart' show AppColors;
import 'pressable.dart' show AppPressable;

class AppBackButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const AppBackButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return AppPressable(
      haptic: false,
      pressedScale: 0.9,
      pressedOpacity: 0.5,
      onTap: onPressed ?? () => context.pop(),
      child: const SizedBox(
        width: 44,
        height: 44,
        child: Icon(
          CupertinoIcons.chevron_back,
          size: 24,
          color: AppColors.foreground,
        ),
      ),
    );
  }
}
