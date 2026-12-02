import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../design/app_colors.dart' show AppColors;
import '../design/app_motion.dart' show AppMotion;
import '../design/app_radius.dart' show AppRadius;
import '../design/app_typo.dart' show AppTypo;
import 'field_error_text.dart' show FieldErrorText;
import 'pressable.dart' show AppPressable;

class CustomTextfield extends HookWidget {
  final String? title;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? hintText;
  final IconData? prefixIcon;
  final Widget? prefix;
  final Widget? suffixIcon;
  final bool isPassword;
  final String? errorText;
  final String? helperText;
  final TextInputType? textInputType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final Iterable<String>? autofillHints;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTap;
  final int? maxLength;
  final int maxLines;
  final bool readOnly;
  final bool enabled;
  final bool autoFocus;
  final bool autocorrect;

  const CustomTextfield({
    super.key,
    this.title,
    this.controller,
    this.focusNode,
    this.hintText,
    this.prefixIcon,
    this.prefix,
    this.suffixIcon,
    this.isPassword = false,
    this.errorText,
    this.helperText,
    this.textInputType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.autofillHints,
    this.inputFormatters,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.maxLength,
    this.maxLines = 1,
    this.readOnly = false,
    this.enabled = true,
    this.autoFocus = false,
    this.autocorrect = true,
  });

  @override
  Widget build(BuildContext context) {
    final internalFocus = useFocusNode();
    final focus = focusNode ?? internalFocus;
    final hasFocus = useListenableSelector(focus, () => focus.hasFocus);
    final obscured = useState(isPassword);
    final hasError = errorText != null;

    final borderColor = hasError
        ? AppColors.destructive
        : hasFocus
        ? AppColors.ring
        : AppColors.border;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Text(title!, style: AppTypo.subhead),
          const SizedBox(height: 8),
        ],
        AnimatedContainer(
          duration: AppMotion.fast,
          curve: AppMotion.standard,
          constraints: BoxConstraints(minHeight: maxLines == 1 ? 54 : 110),
          padding: EdgeInsets.symmetric(
            horizontal: 14,
            vertical: maxLines == 1 ? 0 : 14,
          ),
          decoration: BoxDecoration(
            color: enabled ? AppColors.input : AppColors.muted,
            borderRadius: AppRadius.mdRadius,
            border: Border.all(
              color: borderColor,
              width: hasFocus || hasError ? 1.5 : 1,
            ),
          ),
          child: Row(
            crossAxisAlignment: maxLines == 1
                ? CrossAxisAlignment.center
                : CrossAxisAlignment.start,
            children: [
              if (prefixIcon != null) ...[
                Icon(
                  prefixIcon,
                  size: 20,
                  color: hasFocus
                      ? AppColors.foreground
                      : AppColors.subtleForeground,
                ),
                const SizedBox(width: 10),
              ],
              ?prefix,
              Expanded(
                child: TextField(
                  controller: controller,
                  focusNode: focus,
                  onTapOutside: (_) =>
                      FocusManager.instance.primaryFocus?.unfocus(),
                  obscureText: obscured.value,
                  obscuringCharacter: '•',
                  keyboardType: textInputType,
                  textInputAction: textInputAction,
                  textCapitalization: textCapitalization,
                  autofillHints: autofillHints,
                  inputFormatters: inputFormatters,
                  onChanged: onChanged,
                  onSubmitted: onSubmitted,
                  onTap: onTap,
                  maxLength: maxLength,
                  maxLines: maxLines,
                  readOnly: readOnly,
                  enabled: enabled,
                  autofocus: autoFocus,
                  autocorrect: autocorrect && !isPassword,
                  enableSuggestions: !isPassword,
                  style: AppTypo.body,
                  cursorColor: AppColors.primary,
                  cursorWidth: 1.6,
                  cursorRadius: const Radius.circular(2),
                  decoration: InputDecoration(
                    isCollapsed: true,
                    filled: false,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    hintText: hintText,
                    hintStyle: AppTypo.body.copyWith(
                      color: AppColors.subtleForeground,
                    ),
                    counterText: '',
                  ),
                ),
              ),
              if (isPassword)
                AppPressable(
                  haptic: false,
                  pressedScale: 0.9,
                  onTap: () => obscured.value = !obscured.value,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: AnimatedSwitcher(
                      duration: AppMotion.fast,
                      child: Icon(
                        obscured.value
                            ? CupertinoIcons.eye_slash
                            : CupertinoIcons.eye,
                        key: ValueKey(obscured.value),
                        size: 20,
                        color: AppColors.mutedForeground,
                      ),
                    ),
                  ),
                ),
              ?suffixIcon,
            ],
          ),
        ),
        if (helperText != null && !hasError)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(helperText!, style: AppTypo.footnote),
          ),
        FieldErrorText(error: errorText),
      ],
    );
  }
}
