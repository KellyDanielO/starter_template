import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/design/app_colors.dart' show AppColors;
import '../../../../core/design/app_motion.dart' show AppMotion;
import '../../../../core/design/app_spacing.dart' show AppSpacing;
import '../../../../core/design/app_theme.dart' show AppTheme;
import '../../../../core/design/extension.dart'
    show SpacingExtension, TextStyleExtension, TypoExtension;
import '../../../../core/helpers/app_helpers.dart' show AppHelpers;
import '../../../../core/helpers/formatters.dart' show AppFormat;
import '../../../../core/widgets/alert_dialog.dart' show alertDialog;
import '../../../../core/widgets/circle_icon_button.dart' show CircleIconButton;
import '../../../../core/widgets/confirmation_popup.dart'
    show showConfirmationPopup;
import '../../../../core/widgets/error_view.dart' show CompactErrorView;
import '../../../../core/widgets/network_image.dart' show CustomNetworkImage;
import '../../../../core/widgets/pressable.dart' show AppPressable;
import '../../../../core/widgets/status_pill.dart' show PillTone, StatusPill;
import '../../models/article.dart' show Article;
import '../../../utils/presentation/screens/image_viewer_screen.dart'
    show showImageViewer;
import '../../providers/articles_provider.dart'
    show articleProvider, myArticlesProvider;

const double kCoverHeight = 280;

// Roughly where the in-page title slides under the pinned app bar.
const double _kTitleInBarOffset =
    kCoverHeight - kToolbarHeight + AppSpacing.space12 + AppSpacing.space6;

void showArticleDetail(BuildContext context, Article article) {
  AppHelpers.goNamed(
    routeName: ArticleDetailScreen.routeName,
    context: context,
    extra: article,
  );
}

class ArticleDetailScreen extends HookConsumerWidget {
  static const routeName = '/article';

  final Article initial;

  const ArticleDetailScreen({super.key, required this.initial});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final latest = ref.watch(articleProvider(initial.id));
    final article = latest.value ?? initial;
    final isMine =
        ref
            .watch(myArticlesProvider)
            .value
            ?.any((mine) => mine.id == article.id) ??
        false;
    final deleting = useState(false);
    final scroll = useScrollController();
    final coverUnderStatusBar = useListenableSelector(
      scroll,
      () => !scroll.hasClients || scroll.offset < kCoverHeight - kToolbarHeight,
    );
    final titleInBar = useListenableSelector(
      scroll,
      () => scroll.hasClients && scroll.offset > _kTitleInBarOffset,
    );

    Future<void> delete() async {
      final confirmed = await showConfirmationPopup(
        context: context,
        icon: CupertinoIcons.trash,
        title: 'Delete this article?',
        message: 'It will be removed for everyone. This cannot be undone.',
        confirmLabel: 'Delete',
        destructive: true,
      );
      if (!confirmed) return;
      deleting.value = true;
      final deleted = await ref
          .read(myArticlesProvider.notifier)
          .delete(article.id);
      if (!context.mounted) return;
      deleting.value = false;
      if (!deleted) return;
      context.pop();
      alertDialog(message: 'Article deleted', isError: false);
    }

    return Scaffold(
      body: CustomScrollView(
        controller: scroll,
        slivers: [
          SliverAppBar(
            pinned: true,
            stretch: true,
            expandedHeight: kCoverHeight,
            automaticallyImplyLeading: false,
            centerTitle: true,
            systemOverlayStyle: coverUnderStatusBar
                ? SystemUiOverlayStyle.light
                : AppTheme.overlayStyle,
            shape: titleInBar
                ? const Border(
                    bottom: BorderSide(color: AppColors.border, width: 0.5),
                  )
                : null,
            title: AnimatedOpacity(
              opacity: titleInBar ? 1 : 0,
              duration: AppMotion.fast,
              child: Text(
                article.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.headline,
              ),
            ),
            leadingWidth: 40 + AppSpacing.screen * 2,
            leading: Center(
              child: CircleIconButton(
                icon: CupertinoIcons.chevron_back,
                onTap: () => context.pop(),
              ),
            ),
            actions: [
              if (isMine)
                Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.screen),
                  child: CircleIconButton(
                    icon: CupertinoIcons.trash,
                    color: AppColors.destructive,
                    onTap: deleting.value ? null : delete,
                  ),
                ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: AppPressable(
                pressedScale: 1,
                pressedOpacity: 0.9,
                haptic: false,
                onTap: () => showImageViewer(
                  context,
                  imageUrl: article.coverUrl,
                  heroTag: 'article-cover-${article.id}',
                ),
                child: Hero(
                  tag: 'article-cover-${article.id}',
                  child: CustomNetworkImage(imageUrl: article.coverUrl),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.screen,
              AppSpacing.space6,
              AppSpacing.screen,
              MediaQuery.paddingOf(context).bottom + AppSpacing.space8,
            ),
            sliver: SliverList.list(
              children: [
                Row(
                  children: [
                    StatusPill(
                      label: article.category.label,
                      tone: PillTone.accent,
                    ),
                    AppSpacing.space2.wSpacing,
                    Text(
                      '${article.readMinutes} min read',
                      style: context.footnote,
                    ),
                  ],
                ),
                AppSpacing.space3.hSpacing,
                Text(article.title, style: context.title1),
                AppSpacing.space2.hSpacing,
                Text(
                  '${article.authorName} · '
                  '${AppFormat.smartDate(article.publishedAt)}',
                  style: context.subhead.muted,
                ),
                if (latest.hasError) ...[
                  AppSpacing.space4.hSpacing,
                  CompactErrorView(
                    error: latest.error!,
                    onRetry: () => ref.invalidate(articleProvider(initial.id)),
                  ),
                ],
                AppSpacing.space6.hSpacing,
                Text(article.summary, style: context.bodyMedium),
                AppSpacing.space4.hSpacing,
                Text(article.body, style: context.body),
                12.hSpacing,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
