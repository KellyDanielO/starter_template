import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data_state/no_retry.dart' show noRetry;
import '../../../core/helpers/app_helpers.dart' show AppHelpers;
import '../../../core/models/paged.dart' show Paged, loadNextPage;
import '../../auth/providers/auth_provider.dart' show currentUserIdProvider;
import '../service/article_service.dart' show ArticleService;
import '../models/article.dart' show Article, ArticleCategory, ArticleDraft;

part 'articles_provider.g.dart';

@Riverpod(keepAlive: true)
ArticleService articleService(Ref ref) => ArticleService();

/// Published articles, all of them or only those in [category].
@Riverpod(retry: noRetry)
class ArticleFeed extends _$ArticleFeed {
  @override
  Future<Paged<Article>> build(ArticleCategory? category) async {
    ref.watch(currentUserIdProvider);
    return Paged.first(
      await ref.watch(articleServiceProvider).listArticles(category: category),
    );
  }

  Future<void> loadMore() => loadNextPage(
    state.value,
    (page) => ref
        .read(articleServiceProvider)
        .listArticles(category: category, page: page),
    () => state.value,
    (next) => state = AsyncData(next),
    (article) => article.id,
  );
}

@Riverpod(retry: noRetry)
Future<Article> article(Ref ref, String articleId) {
  ref.watch(currentUserIdProvider);
  return ref.watch(articleServiceProvider).getArticle(articleId);
}

/// Articles this account wrote. Kept alive because the profile and the editor
/// both read it.
@Riverpod(keepAlive: true, retry: noRetry)
class MyArticles extends _$MyArticles {
  @override
  Future<List<Article>> build() {
    ref.watch(currentUserIdProvider);
    return ref.watch(articleServiceProvider).listMine();
  }

  /// Returns null when it could not be published; the error is already shown.
  Future<Article?> create(ArticleDraft draft) async {
    try {
      final article = await ref
          .read(articleServiceProvider)
          .createArticle(draft);
      state = AsyncData([article, ...?state.value]);
      ref.invalidate(articleFeedProvider);
      return article;
    } catch (error) {
      AppHelpers.handleError(error);
      return null;
    }
  }

  Future<bool> delete(String articleId) async {
    try {
      await ref.read(articleServiceProvider).deleteArticle(articleId);
      state = AsyncData([
        for (final article in state.value ?? const <Article>[])
          if (article.id != articleId) article,
      ]);
      ref.invalidate(articleFeedProvider);
      ref.invalidate(articleProvider(articleId));
      return true;
    } catch (error) {
      AppHelpers.handleError(error);
      return false;
    }
  }
}
