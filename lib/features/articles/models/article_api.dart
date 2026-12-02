import 'package:freezed_annotation/freezed_annotation.dart';

import 'article.dart' show Article, ArticleCategory, ArticleDraft;

part 'article_api.freezed.dart';
part 'article_api.g.dart';

@freezed
abstract class ArticleDto with _$ArticleDto {
  const factory ArticleDto({
    required String id,
    required String title,
    @Default('') String summary,
    @Default('') String body,
    @Default('') String category,
    @JsonKey(name: 'cover_url') @Default('') String coverUrl,
    @JsonKey(name: 'author_name') @Default('') String authorName,
    @JsonKey(name: 'read_minutes') @Default(1) int readMinutes,
    @JsonKey(name: 'published_at') required DateTime publishedAt,
  }) = _ArticleDto;

  factory ArticleDto.fromJson(Map<String, dynamic> json) =>
      _$ArticleDtoFromJson(json);
}

@freezed
abstract class ArticleRequest with _$ArticleRequest {
  const factory ArticleRequest({
    required String title,
    required String summary,
    required String body,
    required String category,
  }) = _ArticleRequest;

  factory ArticleRequest.fromJson(Map<String, dynamic> json) =>
      _$ArticleRequestFromJson(json);
}

extension ArticleDtoMapping on ArticleDto {
  Article toArticle() => Article(
    id: id,
    title: title,
    summary: summary,
    body: body,
    category: ArticleCategory.fromServer(category),
    coverUrl: coverUrl,
    authorName: authorName,
    readMinutes: readMinutes,
    publishedAt: publishedAt.toLocal(),
  );
}

extension ArticleDraftMapping on ArticleDraft {
  ArticleRequest toRequest() => ArticleRequest(
    title: title.trim(),
    summary: summary.trim(),
    body: body.trim(),
    category: category.apiName,
  );
}
