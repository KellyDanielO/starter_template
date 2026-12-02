// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'articles_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(articleService)
final articleServiceProvider = ArticleServiceProvider._();

final class ArticleServiceProvider
    extends $FunctionalProvider<ArticleService, ArticleService, ArticleService>
    with $Provider<ArticleService> {
  ArticleServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'articleServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$articleServiceHash();

  @$internal
  @override
  $ProviderElement<ArticleService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ArticleService create(Ref ref) {
    return articleService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ArticleService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ArticleService>(value),
    );
  }
}

String _$articleServiceHash() => r'394b0373eae893b893981876d0afe124308f868f';

/// Published articles, all of them or only those in [category].

@ProviderFor(ArticleFeed)
final articleFeedProvider = ArticleFeedFamily._();

/// Published articles, all of them or only those in [category].
final class ArticleFeedProvider
    extends $AsyncNotifierProvider<ArticleFeed, Paged<Article>> {
  /// Published articles, all of them or only those in [category].
  ArticleFeedProvider._({
    required ArticleFeedFamily super.from,
    required ArticleCategory? super.argument,
  }) : super(
         retry: noRetry,
         name: r'articleFeedProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$articleFeedHash();

  @override
  String toString() {
    return r'articleFeedProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ArticleFeed create() => ArticleFeed();

  @override
  bool operator ==(Object other) {
    return other is ArticleFeedProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$articleFeedHash() => r'5f94d35fd8b03820dd7b4d038fb204a503b19352';

/// Published articles, all of them or only those in [category].

final class ArticleFeedFamily extends $Family
    with
        $ClassFamilyOverride<
          ArticleFeed,
          AsyncValue<Paged<Article>>,
          Paged<Article>,
          FutureOr<Paged<Article>>,
          ArticleCategory?
        > {
  ArticleFeedFamily._()
    : super(
        retry: noRetry,
        name: r'articleFeedProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Published articles, all of them or only those in [category].

  ArticleFeedProvider call(ArticleCategory? category) =>
      ArticleFeedProvider._(argument: category, from: this);

  @override
  String toString() => r'articleFeedProvider';
}

/// Published articles, all of them or only those in [category].

abstract class _$ArticleFeed extends $AsyncNotifier<Paged<Article>> {
  late final _$args = ref.$arg as ArticleCategory?;
  ArticleCategory? get category => _$args;

  FutureOr<Paged<Article>> build(ArticleCategory? category);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Paged<Article>>, Paged<Article>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Paged<Article>>, Paged<Article>>,
              AsyncValue<Paged<Article>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(article)
final articleProvider = ArticleFamily._();

final class ArticleProvider
    extends $FunctionalProvider<AsyncValue<Article>, Article, FutureOr<Article>>
    with $FutureModifier<Article>, $FutureProvider<Article> {
  ArticleProvider._({
    required ArticleFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'articleProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$articleHash();

  @override
  String toString() {
    return r'articleProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Article> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Article> create(Ref ref) {
    final argument = this.argument as String;
    return article(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ArticleProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$articleHash() => r'9b96ab50dd875dbcacb7bc33b810211b24e22c15';

final class ArticleFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Article>, String> {
  ArticleFamily._()
    : super(
        retry: noRetry,
        name: r'articleProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ArticleProvider call(String articleId) =>
      ArticleProvider._(argument: articleId, from: this);

  @override
  String toString() => r'articleProvider';
}

/// Articles this account wrote. Kept alive because the profile and the editor
/// both read it.

@ProviderFor(MyArticles)
final myArticlesProvider = MyArticlesProvider._();

/// Articles this account wrote. Kept alive because the profile and the editor
/// both read it.
final class MyArticlesProvider
    extends $AsyncNotifierProvider<MyArticles, List<Article>> {
  /// Articles this account wrote. Kept alive because the profile and the editor
  /// both read it.
  MyArticlesProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'myArticlesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myArticlesHash();

  @$internal
  @override
  MyArticles create() => MyArticles();
}

String _$myArticlesHash() => r'630c9d0cdf863e2ebaa4bc984aed5012f360a0e5';

/// Articles this account wrote. Kept alive because the profile and the editor
/// both read it.

abstract class _$MyArticles extends $AsyncNotifier<List<Article>> {
  FutureOr<List<Article>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Article>>, List<Article>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Article>>, List<Article>>,
              AsyncValue<List<Article>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
