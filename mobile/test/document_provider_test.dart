import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/providers/document_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('initial state', () {
    final provider = DocumentProvider();

    expect(provider.documents, []);
    expect(provider.isLoading, false);
  });

  test('search updates', () {
    final provider = DocumentProvider();

    provider.setSearch('house');

    expect(provider.searchQuery, 'house');
  });
  test('pagination works', () {
  final provider = DocumentProvider();

  provider.limit = 10;
  provider.offset = 0;

  provider.nextPage();

  expect(provider.offset, 10);
});
}