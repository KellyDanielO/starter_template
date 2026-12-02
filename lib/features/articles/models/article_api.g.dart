// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'article_api.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ArticleDto _$ArticleDtoFromJson(Map<String, dynamic> json) => _ArticleDto(
  id: json['id'] as String,
  title: json['title'] as String,
  summary: json['summary'] as String? ?? '',
  body: json['body'] as String? ?? '',
  category: json['category'] as String? ?? '',
  coverUrl: json['cover_url'] as String? ?? '',
  authorName: json['author_name'] as String? ?? '',
  readMinutes: (json['read_minutes'] as num?)?.toInt() ?? 1,
  publishedAt: DateTime.parse(json['published_at'] as String),
);

Map<String, dynamic> _$ArticleDtoToJson(_ArticleDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'summary': instance.summary,
      'body': instance.body,
      'category': instance.category,
      'cover_url': instance.coverUrl,
      'author_name': instance.authorName,
      'read_minutes': instance.readMinutes,
      'published_at': instance.publishedAt.toIso8601String(),
    };

_ArticleRequest _$ArticleRequestFromJson(Map<String, dynamic> json) =>
    _ArticleRequest(
      title: json['title'] as String,
      summary: json['summary'] as String,
      body: json['body'] as String,
      category: json['category'] as String,
    );

Map<String, dynamic> _$ArticleRequestToJson(_ArticleRequest instance) =>
    <String, dynamic>{
      'title': instance.title,
      'summary': instance.summary,
      'body': instance.body,
      'category': instance.category,
    };
