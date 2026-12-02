import 'dart:math' show min;

import '../../../../core/constants/demo_data.dart' show DemoData;
import '../../../../core/data_state/data_state.dart' show DataFailure;
import '../../../../core/models/paged.dart' show PageOf;
import '../../../../core/models/paginated_response.dart' show PageMeta;
import '../../models/article.dart' show Article, ArticleCategory, ArticleDraft;

// Lives for the app session so creates and deletes show up everywhere, the way
// they would against the real API.
class ArticleMockData {
  const ArticleMockData._();

  static Future<void> latency() =>
      Future<void>.delayed(const Duration(milliseconds: 800));

  static const _titles = [
    'Designing for thumbs, not cursors',
    'Why we moved state into Riverpod notifiers',
    'Shipping weekly without breaking Fridays',
    'A colour system that survives dark mode',
    'Retrofit, Freezed and the boring API layer',
    'Skeletons beat spinners: a case study',
    'What a good empty state actually says',
    'Writing error copy people understand',
    'From Figma tokens to Dart constants',
    'The quiet power of AppSpacing',
    'Hooks that keep widgets small',
    'Pagination that never loses your place',
  ];

  static const _summaries = [
    'Small decisions that add up to an app that feels effortless in one hand.',
    'How a single pattern made our screens predictable and easy to review.',
    'The checklist we run before anything reaches the store.',
    'Semantic tokens first, raw hex values never.',
  ];

  static const _authors = ['Tolu Ade', 'Kemi Bello', 'Chidi Eze', 'Zara Musa'];

  static const _seeded = [
    ArticleCategory.design,
    ArticleCategory.engineering,
    ArticleCategory.product,
  ];

  static final List<Article> _articles = [
    for (var i = 0; i < 34; i++)
      Article(
        id: 'article_${i + 1}',
        title: _titles[i % _titles.length],
        summary: _summaries[i % _summaries.length],
        body: List.filled(
          6,
          'On our team we treat every screen as a contract between design '
          'and engineering. This article walks through how that plays out in '
          'practice, what we learned, and what we would do differently.',
        ).join('\n\n'),
        category: _seeded[i % _seeded.length],
        coverUrl: 'https://picsum.photos/seed/starter$i/800/500',
        authorName: _authors[i % _authors.length],
        readMinutes: 3 + i % 6,
        publishedAt: DateTime.now().subtract(Duration(hours: 7 * i + 2)),
      ),
  ];

  static final List<Article> _mine = [];

  static PageOf<Article> page({
    ArticleCategory? category,
    required int page,
    required int pageSize,
  }) {
    final matching = [
      for (final article in _articles)
        if (category == null || article.category == category) article,
    ];
    final start = (page - 1) * pageSize;
    final totalPages = (matching.length / pageSize).ceil();
    return (
      items: start >= matching.length
          ? <Article>[]
          : matching.sublist(start, min(start + pageSize, matching.length)),
      meta: PageMeta(
        page: page,
        limit: pageSize,
        total: matching.length,
        totalPages: totalPages == 0 ? 1 : totalPages,
      ),
    );
  }

  static Article byId(String id) => _articles.firstWhere(
    (article) => article.id == id,
    orElse: () => throw DataFailure(404, 'Article not found'),
  );

  static List<Article> mine() => List.unmodifiable(_mine);

  static Article create(ArticleDraft draft) {
    final article = Article(
      id: 'article_${DateTime.now().microsecondsSinceEpoch}',
      title: draft.title.trim(),
      summary: draft.summary.trim(),
      body: draft.body.trim(),
      category: draft.category,
      coverUrl: 'https://picsum.photos/seed/${draft.title.hashCode}/800/500',
      authorName: DemoData.name,
      readMinutes: (draft.body.split(' ').length / 200).ceil().clamp(1, 60),
      publishedAt: DateTime.now(),
    );
    _articles.insert(0, article);
    _mine.insert(0, article);
    return article;
  }

  static void delete(String id) {
    _articles.removeWhere((article) => article.id == id);
    _mine.removeWhere((article) => article.id == id);
  }
}
