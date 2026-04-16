import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/providers/dashboard_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('initial state', () {
    final provider = DashboardProvider();

    expect(provider.stats, {});
    expect(provider.recentDocs, []);
    expect(provider.isLoading, false);
  });

  test('loading state changes', () async {
    final provider = DashboardProvider();

    provider.isLoading = true;
    provider.notifyListeners();

    expect(provider.isLoading, true);
  });
}