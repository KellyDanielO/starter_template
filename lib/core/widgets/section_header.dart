import 'package:flutter/widgets.dart';

import '../design/app_typo.dart' show AppTypo;
import 'buttons.dart' show CustomTextButton;

class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionText;
  final VoidCallback? onAction;

  const SectionHeader({
    super.key,
    required this.title,
    this.actionText,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 32),
      child: Row(
        children: [
          Expanded(child: Text(title, style: AppTypo.title3)),
          if (actionText != null)
            CustomTextButton(
              text: actionText!,
              onPressed: onAction,
              style: AppTypo.subhead,
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
            ),
        ],
      ),
    );
  }
}
