import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../design/app_colors.dart' show AppColors;
import '../design/app_spacing.dart' show AppSpacing;
import '../design/app_typo.dart' show AppTypo;

/// A scrollable row of text tabs with a sliding underline, for switching
/// between filters or sections of one screen. [AppTabs.pinned] is a sliver
/// that sticks to the top of a [CustomScrollView] once the content above it
/// has scrolled away.
class AppTabs<T> extends HookWidget {
  final List<(T, String)> options;
  final T selected;
  final ValueChanged<T> onChanged;
  final EdgeInsetsGeometry padding;
  final bool pinned;

  const AppTabs({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
    this.padding = const EdgeInsets.symmetric(
      horizontal: AppSpacing.screen - 12,
    ),
  }) : pinned = false;

  const AppTabs.pinned({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
    this.padding = const EdgeInsets.symmetric(
      horizontal: AppSpacing.screen - 12,
    ),
  }) : pinned = true;

  @override
  Widget build(BuildContext context) {
    final index = options
        .indexWhere((option) => option.$1 == selected)
        .clamp(0, options.length - 1);
    final vsync = useSingleTickerProvider(keys: [options.length]);
    final controller = useMemoized(
      () => TabController(
        length: options.length,
        initialIndex: index,
        vsync: vsync,
      ),
      [options.length],
    );
    useEffect(() => controller.dispose, [controller]);

    useEffect(() {
      if (controller.index != index) controller.animateTo(index);
      return null;
    }, [index]);

    final tabs = TabBar(
      controller: controller,
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      padding: padding,
      labelPadding: const EdgeInsets.symmetric(horizontal: 12),
      indicatorSize: TabBarIndicatorSize.label,
      indicator: const UnderlineTabIndicator(
        borderSide: BorderSide(width: 2.5, color: AppColors.primary),
        borderRadius: BorderRadius.vertical(top: Radius.circular(2)),
      ),
      dividerColor: AppColors.border,
      dividerHeight: 0.5,
      labelColor: AppColors.foreground,
      unselectedLabelColor: AppColors.subtleForeground,
      labelStyle: AppTypo.subhead.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: AppTypo.subhead.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      splashFactory: NoSplash.splashFactory,
      onTap: (tapped) {
        if (tapped == index) return;
        HapticFeedback.selectionClick();
        onChanged(options[tapped].$1);
      },
      tabs: [for (final (_, label) in options) Tab(height: 44, text: label)],
    );

    if (!pinned) return tabs;
    return PinnedHeaderSliver(
      child: ColoredBox(color: AppColors.background, child: tabs),
    );
  }
}
