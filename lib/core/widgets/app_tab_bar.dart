import 'package:flutter/cupertino.dart';

import '../design/app_colors.dart' show AppColors;
import '../design/app_motion.dart' show AppMotion;
import '../design/app_typo.dart' show AppTypo;
import 'pressable.dart' show AppPressable;

class AppTabItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  const AppTabItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}

/// The app's bottom navigation: docked to the bottom edge, icon over label.
class AppTabBar extends StatelessWidget {
  static const barHeight = 56.0;

  final List<AppTabItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppTabBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.card,
        border: Border(top: BorderSide(color: AppColors.border, width: 0.5)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: barHeight,
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: _TabButton(
                    item: items[i],
                    selected: i == currentIndex,
                    onTap: () => onTap(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final AppTabItem item;
  final bool selected;
  final VoidCallback onTap;

  const _TabButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : AppColors.subtleForeground;
    return Semantics(
      selected: selected,
      button: true,
      label: item.label,
      child: AppPressable(
        onTap: onTap,
        haptic: !selected,
        pressedScale: 0.92,
        pressedOpacity: 1,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 3,
          children: [
            AnimatedSwitcher(
              duration: AppMotion.fast,
              child: Icon(
                selected ? item.activeIcon : item.icon,
                key: ValueKey(selected),
                size: 24,
                color: color,
              ),
            ),
            AnimatedDefaultTextStyle(
              duration: AppMotion.fast,
              style: AppTypo.caption.copyWith(
                fontSize: 11,
                color: color,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
              ),
              child: Text(item.label, maxLines: 1),
            ),
          ],
        ),
      ),
    );
  }
}
