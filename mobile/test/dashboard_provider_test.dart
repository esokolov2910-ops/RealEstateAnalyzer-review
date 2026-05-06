import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/providers/dashboard_provider.dart';

import 'fakes/fake_dashboard_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // 🔹 Проверка начального состояния
  test('initial dashboard state is correct', () {
    final provider = DashboardProvider(service: FakeDashboardService());

    expect(provider.stats, {});
    expect(provider.recentDocs, []);
    expect(provider.isLoading, false);
  });

  // 🔹 Загрузка данных
  test('loadDashboard loads stats and documents', () async {
    final provider = DashboardProvider(service: FakeDashboardService());

    await provider.loadDashboard();

    expect(provider.stats['total_documents'], 5);
    expect(provider.stats['total_risks'], 2);
    expect(provider.stats['monthly_analyses'], 3);

    expect(provider.recentDocs.length, 1);
    expect(provider.recentDocs.first['filename'], 'contract.pdf');
  });

  // 🔹 Проверка loading состояния
  test('isLoading toggles correctly', () async {
    final provider = DashboardProvider(service: FakeDashboardService());

    expect(provider.isLoading, false);

    final future = provider.loadDashboard();

    // во время загрузки
    expect(provider.isLoading, true);

    await future;

    // после загрузки
    expect(provider.isLoading, false);
  });
}
