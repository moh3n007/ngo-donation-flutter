import 'package:flutter_test/flutter_test.dart';
import 'package:ngo_donation_app/core/utils/paged_result_mapper.dart';

void main() {
  test('mapToPageResult fills defaults and preserves totals', () {
    final page = mapToPageResult<String>(
      items: const ['a', 'b'],
      page: 2,
      pageSize: 10,
      totalCount: 42,
      totalPages: 5,
    );
    expect(page.items, ['a', 'b']);
    expect(page.page, 2);
    expect(page.pageSize, 10);
    expect(page.totalCount, 42);
    expect(page.totalPages, 5);
  });

  test('mapToPageResult defaults page to 1 and pageSize to items length', () {
    final page = mapToPageResult<int>(items: const [1, 2, 3]);
    expect(page.page, 1);
    expect(page.pageSize, 3);
  });
}
