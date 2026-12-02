import 'package:flutter/widgets.dart';

import '../design/app_colors.dart' show AppColors;
import '../design/app_motion.dart' show AppMotion;
import '../design/app_radius.dart' show AppRadius;
import '../design/app_spacing.dart' show AppSpacing;
import '../design/app_typo.dart' show AppTypo;
import 'pressable.dart' show AppPressable;

/// Single-select chips for picking a value in a form. With [wrap] the chips
/// flow onto new lines; otherwise they scroll in one row.
class FilterChips<T> extends StatelessWidget {
  final List<(T, String)> options;
  final T selected;
  final ValueChanged<T> onChanged;
  final EdgeInsetsGeometry padding;
  final bool wrap;

  const FilterChips({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
    this.padding = const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
    this.wrap = false,
  });

  @override
  Widget build(BuildContext context) {
    Widget chip((T, String) option) {
      final (value, label) = option;
      final active = value == selected;
      return AppPressable(
        pressedScale: 0.95,
        onTap: active ? null : () => onChanged(value),
        child: AnimatedContainer(
          duration: AppMotion.normal,
          curve: AppMotion.standard,
          height: 36,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: active ? AppColors.primary : AppColors.card,
            borderRadius: AppRadius.pillRadius,
            border: Border.all(
              color: active ? AppColors.primary : AppColors.border,
            ),
          ),
          child: Center(
            widthFactor: 1,
            child: AnimatedDefaultTextStyle(
              duration: AppMotion.normal,
              style: AppTypo.subhead.copyWith(
                color: active
                    ? AppColors.primaryForeground
                    : AppColors.foreground,
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
              ),
              child: Text(label),
            ),
          ),
        ),
      );
    }

    if (wrap) {
      return Padding(
        padding: padding,
        child: Wrap(
          spacing: AppSpacing.space2,
          runSpacing: AppSpacing.space2,
          children: [for (final option in options) chip(option)],
        ),
      );
    }

    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: padding,
        itemCount: options.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.space2),
        itemBuilder: (context, index) => chip(options[index]),
      ),
    );
  }
}
