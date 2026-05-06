import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/providers/document_provider.dart';

import 'fakes/fake_dashboard_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // 🔹 Проверка начального состояния
  test('initial state is correct', () {
    final provider = DocumentProvider(service: FakeDashboardService());

    expect(provider.documents, []);
    expect(provider.total, 0);
    expect(provider.isLoading, false);
    expect(provider.searchQuery, '');
    expect(provider.selectedStatus, 'all');
    expect(provider.sortBy, 'date');
  });

  // 🔹 Загрузка документов
  test('loadDocuments loads data from service', () async {
    final provider = DocumentProvider(service: FakeDashboardService());

    await provider.loadDocuments();

    expect(provider.documents.length, 1);
    expect(provider.total, 1);
    expect(provider.documents.first['filename'], 'contract.pdf');
  });

  // 🔹 Поиск
  test('setSearch updates query and resets offset', () {
    final provider = DocumentProvider(service: FakeDashboardService());

    provider.offset = 10;

    provider.setSearch('test');

    expect(provider.searchQuery, 'test');
    expect(provider.offset, 0);
  });

  // 🔹 Фильтр
  test('setStatus updates status and resets offset', () {
    final provider = DocumentProvider(service: FakeDashboardService());

    provider.offset = 10;

    provider.setStatus('done');

    expect(provider.selectedStatus, 'done');
    expect(provider.offset, 0);
  });

  // 🔹 Пагинация вперед
  test('nextPage increases offset', () {
    final provider = DocumentProvider(service: FakeDashboardService());

    provider.limit = 10;
    provider.offset = 0;

    provider.nextPage();

    expect(provider.offset, 10);
  });

  // 🔹 Пагинация назад
  test('prevPage decreases offset', () {
    final provider = DocumentProvider(service: FakeDashboardService());

    provider.limit = 10;
    provider.offset = 10;

    provider.prevPage();

    expect(provider.offset, 0);
  });
}
