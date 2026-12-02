import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../core/constants/app_constants.dart' show AppConstants;
import '../../../../core/models/api_response.dart' show ApiResponse;
import '../../../../core/models/paginated_response.dart' show PaginatedResponse;
import '../../models/article_api.dart';

part 'rest_client.g.dart';

@RestApi()
abstract class RestClient {
  factory RestClient(Dio dio, {String? baseUrl}) = _RestClient;

  @GET(AppConstants.articlesUrl)
  Future<PaginatedResponse<ArticleDto>> getArticles({
    @Header('Authorization') required String token,
    @Query('category') String? category,
    @Query('page') int page = 1,
    @Query('page_size') int pageSize = 10,
  });

  @GET(AppConstants.articleUrl)
  Future<ApiResponse<ArticleDto>> getArticle(
    @Path('articleId') String articleId, {
    @Header('Authorization') required String token,
  });

  @GET(AppConstants.myArticlesUrl)
  Future<ApiResponse<List<ArticleDto>>> getMyArticles({
    @Header('Authorization') required String token,
  });

  @POST(AppConstants.articlesUrl)
  Future<ApiResponse<ArticleDto>> createArticle(
    @Body() ArticleRequest request, {
    @Header('Authorization') required String token,
  });

  @DELETE(AppConstants.articleUrl)
  Future<void> deleteArticle(
    @Path('articleId') String articleId, {
    @Header('Authorization') required String token,
  });
}
