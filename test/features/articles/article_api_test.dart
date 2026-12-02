import 'package:flutter_test/flutter_test.dart';
import 'package:starter_code/features/articles/models/article.dart';
import 'package:starter_code/features/articles/models/article_api.dart';

void main() {
  test('reads the article the server sends', () {
    final article = ArticleDto.fromJson({
      'id': 'a1',
      'title': 'Designing for thumbs',
      'summary': 'Short',
      'body': 'Long',
      'category': 'engineering',
      'cover_url': 'https://cdn/x.jpg',
      'author_name': 'Tolu Ade',
      'read_minutes': 4,
      'published_at': '2026-10-01T10:00:00Z',
    }).toArticle();

    expect(article.id, 'a1');
    expect(article.category, ArticleCategory.engineering);
    expect(article.readMinutes, 4);
    expect(article.publishedAt.isUtc, isFalse);
  });

  test('fills in missing fields and unknown categories', () {
    final article = ArticleDto.fromJson({
      'id': 'a2',
      'title': 'Untitled',
      'category': 'something_new',
      'published_at': '2026-10-01T10:00:00Z',
    }).toArticle();

    expect(article.summary, '');
    expect(article.coverUrl, '');
    expect(article.readMinutes, 1);
    expect(article.category, ArticleCategory.product);
  });

  test('sends a trimmed draft', () {
    const draft = ArticleDraft(
      title: '  Hello  ',
      summary: ' Sum ',
      body: ' Body ',
      category: ArticleCategory.design,
    );

    expect(draft.toRequest().toJson(), {
      'title': 'Hello',
      'summary': 'Sum',
      'body': 'Body',
      'category': 'design',
    });
  });
}
