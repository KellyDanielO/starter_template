import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/design/app_spacing.dart' show AppSpacing;
import '../../../../core/design/extension.dart'
    show SpacingExtension, TypoExtension;
import '../../../../core/helpers/app_helpers.dart' show AppHelpers;
import '../../../../core/helpers/validators.dart' show Validators;
import '../../../../core/widgets/alert_dialog.dart' show alertDialog;
import '../../../../core/widgets/buttons.dart' show CustomRoundedButton;
import '../../../../core/widgets/custom_textfield.dart' show CustomTextfield;
import '../../../../core/widgets/field_error_text.dart' show FieldErrorText;
import '../../../../core/widgets/filter_chips.dart' show FilterChips;
import '../../../../core/widgets/flow_scaffold.dart' show FlowScaffold;
import '../../models/article.dart' show ArticleCategory, ArticleDraft;
import '../../providers/articles_provider.dart' show myArticlesProvider;
import 'article_detail_screen.dart' show ArticleDetailScreen;

const int kMaxTitleLength = 90;
const int kMaxSummaryLength = 160;

void showCreateArticle(BuildContext context) {
  AppHelpers.goNamed(
    routeName: CreateArticleScreen.routeName,
    context: context,
  );
}

class CreateArticleScreen extends HookConsumerWidget {
  static const routeName = '/articles/new';

  const CreateArticleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final title = useTextEditingController();
    final summary = useTextEditingController();
    final body = useTextEditingController();
    final category = useState<ArticleCategory?>(null);

    final titleError = useState<String?>(null);
    final summaryError = useState<String?>(null);
    final bodyError = useState<String?>(null);
    final categoryError = useState<String?>(null);
    final saving = useState(false);

    bool validate() {
      titleError.value = Validators.minLength(title.text, 'title', 6);
      summaryError.value = Validators.required(summary.text, 'summary');
      bodyError.value = Validators.minLength(body.text, 'article', 40);
      categoryError.value = Validators.selection(category.value, 'category');
      return [
        titleError.value,
        summaryError.value,
        bodyError.value,
        categoryError.value,
      ].every((error) => error == null);
    }

    Future<void> publish() async {
      if (!validate()) return;
      FocusManager.instance.primaryFocus?.unfocus();
      saving.value = true;
      final article = await ref
          .read(myArticlesProvider.notifier)
          .create(
            ArticleDraft(
              title: title.text,
              summary: summary.text,
              body: body.text,
              category: category.value!,
            ),
          );
      if (!context.mounted) return;
      saving.value = false;
      if (article == null) return;
      alertDialog(message: 'Article published', isError: false);
      AppHelpers.goReplace(
        routeName: ArticleDetailScreen.routeName,
        context: context,
        extra: article,
      );
    }

    return FlowScaffold(
      title: 'New article',
      bottom: CustomRoundedButton(
        text: 'Publish',
        isLoading: saving.value,
        onPressed: publish,
      ),
      children: [
        CustomTextfield(
          title: 'Title',
          controller: title,
          hintText: 'What is it about?',
          maxLength: kMaxTitleLength,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.next,
          errorText: titleError.value,
          onChanged: (_) => titleError.value = null,
        ),
        AppSpacing.space5.hSpacing,
        Text('Category', style: context.subhead),
        AppSpacing.space2.hSpacing,
        FilterChips<ArticleCategory?>(
          wrap: true,
          padding: EdgeInsets.zero,
          options: [
            for (final each in ArticleCategory.values) (each, each.label),
          ],
          selected: category.value,
          onChanged: (value) {
            category.value = value;
            categoryError.value = null;
          },
        ),
        FieldErrorText(error: categoryError.value),
        AppSpacing.space5.hSpacing,
        CustomTextfield(
          title: 'Summary',
          controller: summary,
          hintText: 'One or two lines for the feed',
          maxLength: kMaxSummaryLength,
          maxLines: 3,
          textCapitalization: TextCapitalization.sentences,
          helperText: 'Shown on the article card.',
          errorText: summaryError.value,
          onChanged: (_) => summaryError.value = null,
        ),
        AppSpacing.space5.hSpacing,
        CustomTextfield(
          title: 'Article',
          controller: body,
          hintText: 'Write it out…',
          maxLines: 10,
          textCapitalization: TextCapitalization.sentences,
          errorText: bodyError.value,
          onChanged: (_) => bodyError.value = null,
        ),
      ],
    );
  }
}
