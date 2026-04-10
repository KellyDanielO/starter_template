import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:starter_code/core/design/extension.dart';

import '../design/app_colors.dart' show AppColors;
import '../design/app_fonts.dart' show AppFonts;

class CustomTextfield extends StatelessWidget {
  final String? title;
  final TextEditingController? controller;
  final int? minLines;
  final int? maxLines;
  final bool? readOnly;
  final TextInputAction? textInputAction;
  final TextInputType? textInputType;
  final String? hintText;
  final Widget? label;
  final TextStyle? hintTextStyle;
  final TextStyle? textStyle;
  final TextStyle? titleStyle;
  final int? maxLength;
  final void Function()? onTap;
  final String? prefixText;
  final String? info;
  final BorderRadius? borderRadius;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final bool filled;
  final Color? fillColor;
  final InputBorder? border;
  final double? fontSize;
  final FontWeight? fontWeight;
  final void Function(String)? onChanged;
  final bool autoFocus;
  final bool autocorrect;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;

  const CustomTextfield({
    super.key,
    this.title,
    this.controller,
    this.minLines = 1,
    this.maxLines = 1,
    this.readOnly,
    this.textInputAction,
    this.textInputType,
    this.hintText,
    this.label,
    this.hintTextStyle,
    this.obscureText = false,
    this.autocorrect = true,
    this.textStyle,
    this.titleStyle,
    this.maxLength,
    this.onTap,
    this.prefixText,
    this.info,
    this.borderRadius,
    this.prefixIcon,
    this.suffixIcon,
    this.filled = false,
    this.fillColor,
    this.border,
    this.fontSize,
    this.fontWeight,
    this.onChanged,
    this.autoFocus = false,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (title != null)
          Row(
            spacing: 5,
            children: [
              Text(title!, style: titleStyle ?? context.bodyMedium),
              // if (info != null)
              //   InfoTooltip(
              //     tooltipMessage: info!,
              //   )
            ],
          ),
        TextField(
          controller: controller,
          minLines: maxLines,
          maxLines: maxLines,
          keyboardType: textInputType,
          textInputAction: textInputAction,
          textCapitalization: textCapitalization,
          readOnly: readOnly ?? false,
          autocorrect: autocorrect,
          style: TextStyle(
            fontSize: fontSize ?? 14,
            fontFamily: AppFonts.main,
            fontWeight: fontWeight,
          ),
          onTap: onTap,
          autofocus: autoFocus,
          maxLength: maxLength,
          obscureText: obscureText,
          onChanged: onChanged,
          inputFormatters: inputFormatters,
          cursorColor: AppColors.primary,
          decoration: InputDecoration(
            hintText: hintText,
            label: label,
            prefixIcon: prefixIcon,
            border:
                border ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.stroke40),
                ),
            focusedBorder:
                border ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.stroke40),
                ),
            enabledBorder:
                border ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.stroke40),
                ),
            fillColor: fillColor ?? Color(0xFFFAFCFF),
            filled: filled,
            contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 19),
            hintStyle: TextStyle(
              fontSize: fontSize ?? 16,
              color: context.bodyMedium.color,
              fontWeight: fontWeight ?? FontWeight.w500,
            ),
            prefixText: prefixText,
            suffixIcon: suffixIcon,
          ),
        ),
      ],
    );
  }
}
