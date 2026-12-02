import 'package:flutter/cupertino.dart';

import '../design/app_colors.dart' show AppColors;
import '../design/app_motion.dart' show AppMotion;
import '../design/app_radius.dart' show AppRadius;
import '../design/app_typo.dart' show AppTypo;
import 'pressable.dart' show AppPressable;

class CustomRoundedButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final Widget? icon;
  final Color? btnColor;
  final Color? textColor;
  final double? height;
  final double? width;
  final BorderRadius? borderRadius;

  const CustomRoundedButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.btnColor,
    this.textColor,
    this.height,
    this.width,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return _ButtonBase(
      text: text,
      onPressed: onPressed,
      isLoading: isLoading,
      icon: icon,
      height: height,
      width: width,
      borderRadius: borderRadius,
      background: btnColor ?? AppColors.primary,
      foreground: textColor ?? AppColors.primaryForeground,
    );
  }
}

class CustomOutlinedRoundedButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final Widget? icon;
  final Color? borderColor;
  final Color? textColor;
  final double? height;
  final double? width;
  final BorderRadius? borderRadius;

  const CustomOutlinedRoundedButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.borderColor,
    this.textColor,
    this.height,
    this.width,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return _ButtonBase(
      text: text,
      onPressed: onPressed,
      isLoading: isLoading,
      icon: icon,
      height: height,
      width: width,
      borderRadius: borderRadius,
      background: AppColors.card,
      foreground: textColor ?? AppColors.foreground,
      border: borderColor ?? AppColors.border,
    );
  }
}

class CustomTextButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? textColor;
  final TextStyle? style;
  final EdgeInsetsGeometry padding;

  const CustomTextButton({
    super.key,
    required this.text,
    this.onPressed,
    this.textColor,
    this.style,
    this.padding = const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
  });

  @override
  Widget build(BuildContext context) {
    return AppPressable(
      onTap: onPressed,
      pressedScale: 1,
      pressedOpacity: 0.5,
      haptic: false,
      child: Padding(
        padding: padding,
        child: Text(
          text,
          style: (style ?? AppTypo.button).copyWith(
            color: textColor ?? AppColors.primary,
          ),
        ),
      ),
    );
  }
}

class _ButtonBase extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final Widget? icon;
  final double? height;
  final double? width;
  final BorderRadius? borderRadius;
  final Color background;
  final Color foreground;
  final Color? border;

  const _ButtonBase({
    required this.text,
    required this.onPressed,
    required this.isLoading,
    required this.icon,
    required this.height,
    required this.width,
    required this.borderRadius,
    required this.background,
    required this.foreground,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    final disabled = onPressed == null;

    return AppPressable(
      onTap: disabled || isLoading ? null : onPressed,
      child: AnimatedOpacity(
        duration: AppMotion.normal,
        opacity: disabled && !isLoading ? 0.4 : 1,
        child: Container(
          height: height ?? 54,
          width: width ?? double.infinity,
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: background,
            borderRadius: borderRadius ?? AppRadius.mdRadius,
            border: border == null ? null : Border.all(color: border!),
          ),
          child: AnimatedSwitcher(
            duration: AppMotion.fast,
            child: isLoading
                ? CupertinoActivityIndicator(
                    key: const ValueKey('loading'),
                    color: foreground,
                  )
                : Row(
                    key: ValueKey(text),
                    mainAxisSize: MainAxisSize.min,
                    spacing: 10,
                    children: [
                      ?icon,
                      Flexible(
                        child: Text(
                          text,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypo.button.copyWith(color: foreground),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
