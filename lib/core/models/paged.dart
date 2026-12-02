import 'paginated_response.dart' show PageMeta;

typedef PageOf<T> = ({List<T> items, PageMeta meta});

/// A list loaded one page at a time. [loadMoreError] is kept apart from the
/// provider's error so a failed next page never hides what is already shown.
class Paged<T> {
  final List<T> items;
  final int page;
  final int totalPages;
  final int total;
  final bool isLoadingMore;
  final Object? loadMoreError;

  const Paged({
    required this.items,
    required this.page,
    required this.totalPages,
    required this.total,
    this.isLoadingMore = false,
    this.loadMoreError,
  });

  factory Paged.first(PageOf<T> first) => Paged(
    items: first.items,
    page: first.meta.page,
    totalPages: first.meta.totalPages,
    total: first.meta.total,
  );

  bool get hasMore => page < totalPages;

  bool get canLoadMore => hasMore && !isLoadingMore;

  Paged<T> loading() => _copy(isLoadingMore: true);

  Paged<T> failed(Object error) => _copy(loadMoreError: error);

  /// Items already shown are not repeated when rows shifted between pages.
  Paged<T> append(PageOf<T> next, Object Function(T) idOf) {
    final seen = {for (final item in items) idOf(item)};
    return Paged(
      items: [
        ...items,
        for (final item in next.items)
          if (!seen.contains(idOf(item))) item,
      ],
      page: next.meta.page,
      totalPages: next.meta.totalPages,
      total: next.meta.total,
    );
  }

  /// Puts a new item on top, as when it was just created here.
  Paged<T> prepend(T item) => _copy(items: [item, ...items], total: total + 1);

  Paged<T> map(T Function(T) update) =>
      _copy(items: [for (final item in items) update(item)]);

  Paged<T> where(bool Function(T) keep) {
    final kept = [
      for (final item in items)
        if (keep(item)) item,
    ];
    return _copy(items: kept, total: total - (items.length - kept.length));
  }

  Paged<T> _copy({
    List<T>? items,
    int? total,
    bool isLoadingMore = false,
    Object? loadMoreError,
  }) => Paged(
    items: items ?? this.items,
    page: page,
    totalPages: totalPages,
    total: total ?? this.total,
    isLoadingMore: isLoadingMore,
    loadMoreError: loadMoreError,
  );
}

/// Loads the page after [current] into a paged list, keeping what is shown
/// when it fails. [latest] is read again after the fetch, so a list refreshed
/// meanwhile is left alone.
Future<void> loadNextPage<T>(
  Paged<T>? current,
  Future<PageOf<T>> Function(int page) fetch,
  Paged<T>? Function() latest,
  void Function(Paged<T>) set,
  Object Function(T) idOf,
) async {
  if (current == null || !current.canLoadMore) return;
  set(current.loading());
  try {
    final next = await fetch(current.page + 1);
    final now = latest();
    if (now == null || now.page != current.page) return;
    set(now.append(next, idOf));
  } catch (error) {
    final now = latest();
    if (now != null && now.page == current.page) set(now.failed(error));
  }
}
