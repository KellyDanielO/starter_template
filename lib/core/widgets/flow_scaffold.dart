import 'package:flutter/material.dart';

import '../design/app_colors.dart' show AppColors;
import '../design/app_spacing.dart' show AppSpacing;
import '../design/app_typo.dart' show AppTypo;
import '../design/extension.dart' show KeyboardExtension;
import 'app_back_button.dart' show AppBackButton;

class FlowScaffold extends StatelessWidget {
  final String title;
  final List<Widget> children;
  final Widget? bottom;
  final VoidCallback? onBack;
  final ScrollController? scrollController;
  final ScrollPhysics? scrollPhysics;

  const FlowScaffold({
    super.key,
    required this.title,
    required this.children,
    this.bottom,
    this.onBack,
    this.scrollController,
    this.scrollPhysics,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            SizedBox(
              height: 48,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    AppBackButton(onPressed: onBack),
                    Expanded(
                      child: Text(
                        title,
                        textAlign: TextAlign.center,
                        style: AppTypo.headline,
                      ),
                    ),
                    const SizedBox(width: 44),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView(
                controller: scrollController,
                physics: scrollPhysics,
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screen,
                  AppSpacing.space2,
                  AppSpacing.screen,
                  AppSpacing.space5,
                ),
                children: children,
              ),
            ),
            if (bottom != null)
              Container(
                decoration: const BoxDecoration(
                  color: AppColors.card,
                  border: Border(
                    top: BorderSide(color: AppColors.border, width: 0.5),
                  ),
                ),
                child: SafeArea(
                  top: false,
                  minimum: const EdgeInsets.only(bottom: AppSpacing.space3),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.screen,
                      AppSpacing.space3,
                      AppSpacing.screen,
                      0,
                    ),
                    child: bottom,
                  ),
                ),
              ),
          ],
        ),
      ),
    ).dismissKeyboardOnTap;
  }
}
