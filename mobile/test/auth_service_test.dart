import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/data/auth_service.dart';

void main() {
  late AuthService authService;

  setUp(() {
    authService = AuthService();
  });

  test('AuthService создаётся', () {
    expect(authService, isNotNull);
  });

  test('AuthService имеет методы login/register', () {
    expect(authService.login, isNotNull);
    expect(authService.register, isNotNull);
  });
}
