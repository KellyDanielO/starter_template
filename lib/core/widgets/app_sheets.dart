import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../design/app_colors.dart' show AppColors;
import '../design/app_radius.dart' show AppRadius;
import '../design/app_spacing.dart' show AppSpacing;
import '../design/app_typo.dart' show AppTypo;
import 'buttons.dart' show CustomTextButton;
import 'app_search_field.dart' show AppSearchField;
import 'pressable.dart' show AppPressable;

Future<String?> showOptionSheet({
  required BuildContext context,
  required String title,
  required List<String> options,
  String? selected,
  bool searchable = false,
}) {
  FocusManager.instance.primaryFocus?.unfocus();
  return showModalBottomSheet<String>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: false,
    builder: (_) => _OptionSheet(
      title: title,
      options: options,
      selected: selected,
      searchable: searchable,
    ),
  );
}

Future<DateTime?> showDateSheet({
  required BuildContext context,
  required String title,
  required DateTime minimum,
  required DateTime maximum,
  DateTime? initial,
}) {
  FocusManager.instance.primaryFocus?.unfocus();
  return showModalBottomSheet<DateTime>(
    context: context,
    useRootNavigator: true,
    useSafeArea: true,
    showDragHandle: false,
    builder: (_) => _DateSheet(
      title: title,
      minimum: minimum,
      maximum: maximum,
      initial: initial ?? maximum,
    ),
  );
}

class AppSheetHeader extends StatelessWidget {
  final String title;
  final Widget? trailing;

  const AppSheetHeader({super.key, required this.title, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36,
          height: 5,
          margin: const EdgeInsets.only(top: 8, bottom: 14),
          decoration: const BoxDecoration(
            color: AppColors.border,
            borderRadius: AppRadius.pillRadius,
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.screen,
            0,
            trailing == null ? AppSpacing.screen : AppSpacing.space3,
            AppSpacing.space2,
          ),
          child: SizedBox(
            height: 40,
            child: Row(
              children: [
                Expanded(child: Text(title, style: AppTypo.headline)),
                ?trailing,
              ],
            ),
          ),
        ),
      ],
    );
  }
}

double sheetBottomInset(BuildContext context) {
  final inset = MediaQuery.viewPaddingOf(context).bottom;
  return inset > 0 ? inset : AppSpacing.space4;
}

class _OptionSheet extends HookWidget {
  final String title;
  final List<String> options;
  final String? selected;
  final bool searchable;

  const _OptionSheet({
    required this.title,
    required this.options,
    required this.selected,
    required this.searchable,
  });

  @override
  Widget build(BuildContext context) {
    final query = useState('');
    final filtered = options
        .where((o) => o.toLowerCase().contains(query.value.toLowerCase()))
        .toList();
    final maxHeight = MediaQuery.sizeOf(context).height * 0.75;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppSheetHeader(title: title),
            if (searchable)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screen,
                  0,
                  AppSpacing.screen,
                  AppSpacing.space2,
                ),
                child: AppSearchField(
                  onChanged: (value) => query.value = value,
                ),
              ),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                padding: EdgeInsets.only(bottom: sheetBottomInset(context)),
                itemCount: filtered.length,
                separatorBuilder: (_, _) => const Divider(
                  indent: AppSpacing.screen,
                  endIndent: AppSpacing.screen,
                ),
                itemBuilder: (context, index) {
                  final option = filtered[index];
                  final isSelected = option == selected;
                  return AppPressable(
                    pressedScale: 1,
                    pressedOpacity: 0.5,
                    onTap: () => Navigator.of(context).pop(option),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.screen,
                        vertical: 15,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              option,
                              style: isSelected
                                  ? AppTypo.bodyMedium.copyWith(
                                      color: AppColors.primary,
                                    )
                                  : AppTypo.body,
                            ),
                          ),
                          if (isSelected)
                            const Icon(
                              CupertinoIcons.checkmark_alt,
                              size: 20,
                              color: AppColors.primary,
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DateSheet extends HookWidget {
  final String title;
  final DateTime minimum;
  final DateTime maximum;
  final DateTime initial;

  const _DateSheet({
    required this.title,
    required this.minimum,
    required this.maximum,
    required this.initial,
  });

  @override
  Widget build(BuildContext context) {
    final value = useState(initial);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppSheetHeader(
          title: title,
          trailing: CustomTextButton(
            text: 'Done',
            onPressed: () => Navigator.of(context).pop(value.value),
          ),
        ),
        SizedBox(
          height: 184,
          child: CupertinoDatePicker(
            mode: CupertinoDatePickerMode.date,
            dateOrder: DatePickerDateOrder.dmy,
            initialDateTime: initial,
            minimumDate: minimum,
            maximumDate: maximum,
            onDateTimeChanged: (date) => value.value = date,
          ),
        ),
        SizedBox(height: sheetBottomInset(context)),
      ],
    );
  }
}
