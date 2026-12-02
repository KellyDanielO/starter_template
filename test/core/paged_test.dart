import 'package:flutter_test/flutter_test.dart';
import 'package:starter_code/core/models/paged.dart';
import 'package:starter_code/core/models/paginated_response.dart';

PageOf<int> pageOf(List<int> items, {int page = 1, int totalPages = 3}) => (
  items: items,
  meta: PageMeta(
    page: page,
    limit: items.length,
    total: totalPages * items.length,
    totalPages: totalPages,
  ),
);

void main() {
  test('appends the next page without repeating shifted rows', () {
    final first = Paged.first(pageOf([1, 2, 3]));
    final next = first.append(pageOf([3, 4, 5], page: 2), (id) => id);

    expect(next.items, [1, 2, 3, 4, 5]);
    expect(next.page, 2);
    expect(next.hasMore, isTrue);
  });

  test('stops loading more on the last page', () {
    final last = Paged.first(pageOf([1], totalPages: 1));

    expect(last.hasMore, isFalse);
    expect(last.canLoadMore, isFalse);
  });

  test('keeps what is shown when the next page fails', () async {
    Paged<int>? state = Paged.first(pageOf([1, 2]));

    await loadNextPage<int>(
      state,
      (_) async => throw Exception('offline'),
      () => state,
      (next) => state = next,
      (id) => id,
    );

    expect(state!.items, [1, 2]);
    expect(state!.loadMoreError, isNotNull);
    expect(state!.isLoadingMore, isFalse);
  });
}
