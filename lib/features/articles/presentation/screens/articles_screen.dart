import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/design/app_colors.dart' show AppColors;
import '../../../../core/design/app_spacing.dart' show AppSpacing;
import '../../../../core/helpers/formatters.dart' show AppFormat;
import '../../../../core/widgets/app_skeleton.dart' show AppSkeleton;
import '../../../../core/widgets/buttons.dart' show CustomRoundedButton;
import '../../../../core/widgets/empty_view.dart' show EmptyView;
import '../../../../core/widgets/error_view.dart' show ErrorView;
import '../../../../core/widgets/app_tabs.dart' show AppTabs;
import '../../../../core/widgets/load_more_footer.dart'
    show LoadMoreFooter, loadMoreWhenNearEnd;
import '../../../../core/widgets/pressable.dart' show AppPressable;
import '../../../../core/widgets/screen_header.dart' show ScreenHeader;
import '../../../auth/providers/auth_provider.dart' show currentUserProvider;
import '../../models/article.dart' show Article, ArticleCategory;
import '../../providers/articles_provider.dart' show articleFeedProvider;
import '../widgets/article_card.dart' show ArticleCard;
import '../widgets/article_skeletons.dart'
    show kSkeletonArticle, kSkeletonArticles;
import 'create_article_screen.dart' show showCreateArticle;

class ArticlesScreen extends HookConsumerWidget {
  static const routeName = '/articles';

  const ArticlesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final category = useState<ArticleCategory?>(null);
    final feed = articleFeedProvider(category.value);
    final firstName = ref.watch(currentUserProvider).value?.firstName;

    Future<void> refresh() async {
      try {
        final _ = await ref.refresh(feed.future);
      } catch (_) {}
    }

    Widget list(List<Article> articles) => SliverList.separated(
      itemCount: articles.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.space4),
      itemBuilder: (context, index) => ArticleCard(article: articles[index]),
    );

    const listPadding = EdgeInsets.fromLTRB(
      AppSpacing.screen,
      AppSpacing.space4,
      AppSpacing.screen,
      AppSpacing.space4,
    );

    List<Widget> content() => ref
        .watch(feed)
        .when(
          data: (paged) => paged.items.isEmpty
              ? [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: EmptyView(
                      icon: CupertinoIcons.doc_text,
                      title: category.value == null
                          ? 'No articles yet'
                          : 'Nothing in ${category.value!.label} yet',
                      message: 'Be the first to write one.',
                      action: CustomRoundedButton(
                        text: 'Write an article',
                        width: 200,
                        height: 46,
                        onPressed: () => showCreateArticle(context),
                      ),
                    ),
                  ),
                ]
              : [
                  SliverPadding(
                    padding: listPadding,
                    sliver: list(paged.items),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.screen,
                      0,
                      AppSpacing.screen,
                      AppSpacing.space4,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: LoadMoreFooter(
                        isLoading: paged.isLoadingMore,
                        error: paged.loadMoreError,
                        onRetry: ref.read(feed.notifier).loadMore,
                        skeleton: ArticleCard(article: kSkeletonArticle),
                      ),
                    ),
                  ),
                ],
          loading: () => [
            AppSkeleton.sliver(
              child: SliverPadding(
                padding: listPadding,
                sliver: list(kSkeletonArticles),
              ),
            ),
          ],
          error: (error, _) => [
            SliverFillRemaining(
              hasScrollBody: false,
              child: ErrorView(
                error: error,
                onRetry: () => ref.invalidate(feed),
              ),
            ),
          ],
        );

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator.adaptive(
          onRefresh: refresh,
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) => loadMoreWhenNearEnd(
              notification,
              ref.read(feed.notifier).loadMore,
            ),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: ScreenHeader(
                    title: 'Articles',
                    subtitle: firstName == null
                        ? 'Notes from the team'
                        : '${AppFormat.greeting()}, $firstName',
                    actions: [
                      AppPressable(
                        onTap: () => showCreateArticle(context),
                        child: const SizedBox(
                          width: 44,
                          height: 44,
                          child: Icon(
                            CupertinoIcons.square_pencil,
                            color: AppColors.foreground,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                AppTabs<ArticleCategory?>.pinned(
                  options: [
                    (null, 'All'),
                    for (final each in ArticleCategory.values)
                      (each, each.label),
                  ],
                  selected: category.value,
                  onChanged: (value) => category.value = value,
                ),
                ...content(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
