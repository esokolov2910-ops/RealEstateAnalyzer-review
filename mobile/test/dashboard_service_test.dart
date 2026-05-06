import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/services/dashboard_service.dart';

void main() {
  test('DashboardService создаётся', () {
    final service = DashboardService();

    expect(service, isNotNull);
  });
}
