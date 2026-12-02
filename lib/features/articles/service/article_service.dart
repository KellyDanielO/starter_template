import '../../../core/constants/app_constants.dart' show AppConstants;
import '../../../core/helpers/app_helpers.dart' show AppHelpers;
import '../../../core/models/paged.dart' show PageOf;
import '../models/article.dart' show Article, ArticleCategory, ArticleDraft;
import '../models/article_api.dart';
import 'mock/article_mock_data.dart' show ArticleMockData;
import 'remote/rest_client.dart' show RestClient;

const int kArticlePageSize = 10;

class ArticleService {
  final RestClient client;

  ArticleService({RestClient? client})
    : client = client ?? RestClient(AppHelpers().dioConfig());

  Future<String> _token() => AppHelpers().bearerToken();

  Future<PageOf<Article>> listArticles({
    ArticleCategory? category,
    int page = 1,
  }) => AppHelpers.handleApiRequest(() async {
    if (AppConstants.useMockData) {
      await ArticleMockData.latency();
      return ArticleMockData.page(
        category: category,
        page: page,
        pageSize: kArticlePageSize,
      );
    }
    final response = await client.getArticles(
      token: await _token(),
      category: category?.apiName,
      page: page,
      pageSize: kArticlePageSize,
    );
    return (
      items: [for (final article in response.data) article.toArticle()],
      meta: response.meta,
    );
  });

  Future<Article> getArticle(String id) =>
      AppHelpers.handleApiRequest(() async {
        if (AppConstants.useMockData) {
          await ArticleMockData.latency();
          return ArticleMockData.byId(id);
        }
        final response = await client.getArticle(id, token: await _token());
        return response.data.toArticle();
      });

  Future<List<Article>> listMine() => AppHelpers.handleApiRequest(() async {
    if (AppConstants.useMockData) {
      await ArticleMockData.latency();
      return ArticleMockData.mine();
    }
    final response = await client.getMyArticles(token: await _token());
    return [for (final article in response.data) article.toArticle()];
  });

  Future<Article> createArticle(ArticleDraft draft) =>
      AppHelpers.handleApiRequest(() async {
        if (AppConstants.useMockData) {
          await ArticleMockData.latency();
          return ArticleMockData.create(draft);
        }
        final response = await client.createArticle(
          draft.toRequest(),
          token: await _token(),
        );
        return response.data.toArticle();
      });

  Future<void> deleteArticle(String id) =>
      AppHelpers.handleApiRequest(() async {
        if (AppConstants.useMockData) {
          await ArticleMockData.latency();
          return ArticleMockData.delete(id);
        }
        await client.deleteArticle(id, token: await _token());
      });
}
