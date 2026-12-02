import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../design/app_colors.dart' show AppColors;
import '../design/app_motion.dart' show AppMotion;
import '../design/app_radius.dart' show AppRadius;
import '../design/app_typo.dart' show AppTypo;
import 'pressable.dart' show AppPressable;

class AppSearchTrigger extends StatelessWidget {
  final String hintText;
  final VoidCallback? onTap;

  const AppSearchTrigger({super.key, required this.hintText, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: onTap != null,
      child: AppPressable(
        onTap: onTap,
        pressedScale: 0.99,
        child: _SearchFrame(
          child: Text(
            hintText,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypo.callout.copyWith(color: AppColors.mutedForeground),
          ),
        ),
      ),
    );
  }
}

class AppSearchField extends HookWidget {
  final String hintText;
  final ValueChanged<String> onChanged;
  final bool autoFocus;
  final FocusNode? focusNode;

  const AppSearchField({
    super.key,
    required this.onChanged,
    this.hintText = 'Search',
    this.autoFocus = false,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController();
    final localFocus = useFocusNode();
    final focus = focusNode ?? localFocus;
    final hasText = useListenableSelector(
      controller,
      () => controller.text.isNotEmpty,
    );

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: focus.requestFocus,
      child: _SearchFrame(
        trailing: AnimatedOpacity(
          duration: AppMotion.fast,
          opacity: hasText ? 1 : 0,
          child: AppPressable(
            haptic: false,
            pressedScale: 0.9,
            onTap: hasText
                ? () {
                    controller.clear();
                    onChanged('');
                  }
                : null,
            child: const Padding(
              padding: EdgeInsets.only(left: 6),
              child: Icon(
                CupertinoIcons.xmark_circle_fill,
                size: 17,
                color: AppColors.subtleForeground,
              ),
            ),
          ),
        ),
        child: TextField(
          controller: controller,
          focusNode: focus,
          onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
          autofocus: autoFocus,
          autocorrect: false,
          textInputAction: TextInputAction.search,
          onChanged: onChanged,
          style: AppTypo.callout,
          cursorColor: AppColors.primary,
          cursorWidth: 1.6,
          decoration: InputDecoration(
            isCollapsed: true,
            filled: false,
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            hintText: hintText,
            hintStyle: AppTypo.callout.copyWith(
              color: AppColors.mutedForeground,
            ),
          ),
        ),
      ),
    );
  }
}

class _SearchFrame extends StatelessWidget {
  final Widget child;
  final Widget? trailing;

  const _SearchFrame({required this.child, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: const BoxDecoration(
        color: AppColors.muted,
        borderRadius: AppRadius.smRadius,
      ),
      child: Row(
        children: [
          const Icon(
            CupertinoIcons.search,
            size: 18,
            color: AppColors.mutedForeground,
          ),
          const SizedBox(width: 8),
          Expanded(child: child),
          ?trailing,
        ],
      ),
    );
  }
}
