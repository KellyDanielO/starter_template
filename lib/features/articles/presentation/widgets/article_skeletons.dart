import '../../models/article.dart' show Article, ArticleCategory;

/// Stand-in rows for the skeleton loader, shaped like real ones so nothing
/// jumps when the data lands.
final Article kSkeletonArticle = Article(
  id: 'skeleton',
  title: 'A placeholder article title that wraps',
  summary: 'A short summary line that runs long enough to wrap onto two lines.',
  body: '',
  category: ArticleCategory.design,
  coverUrl: '',
  authorName: 'Author name',
  readMinutes: 5,
  publishedAt: DateTime(2026),
);

final List<Article> kSkeletonArticles = List.filled(4, kSkeletonArticle);
