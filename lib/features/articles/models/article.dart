enum ArticleCategory {
  design('Design'),
  engineering('Engineering'),
  product('Product'),
  culture('Culture');

  final String label;

  const ArticleCategory(this.label);

  String get apiName => name;

  /// Anything the app doesn't know yet falls back to [product], so older
  /// builds still show the article.
  static ArticleCategory fromServer(String value) => values.firstWhere(
    (category) => category.apiName == value,
    orElse: () => product,
  );
}

class Article {
  final String id;
  final String title;
  final String summary;
  final String body;
  final ArticleCategory category;
  final String coverUrl;
  final String authorName;
  final int readMinutes;
  final DateTime publishedAt;

  const Article({
    required this.id,
    required this.title,
    required this.summary,
    required this.body,
    required this.category,
    required this.coverUrl,
    required this.authorName,
    required this.readMinutes,
    required this.publishedAt,
  });
}

class ArticleDraft {
  final String title;
  final String summary;
  final String body;
  final ArticleCategory category;

  const ArticleDraft({
    required this.title,
    required this.summary,
    required this.body,
    required this.category,
  });
}
