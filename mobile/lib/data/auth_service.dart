import 'package:shared_preferences/shared_preferences.dart';
import 'package:mobile/services/api_client.dart';

class AuthService {
  final ApiClient apiClient;

  AuthService({ApiClient? apiClient})
      : apiClient = apiClient ?? ApiClient();

  // 🔥 регистрация
  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    return await apiClient.post(
      '/auth/register',
      auth: false,
      body: {
        'name': name,
        'email': email,
        'password': password,
      },
    );
  }

  // 🔥 логин
  Future<void> login({
    required String email,
    required String password,
  }) async {
    final data = await apiClient.post(
      '/auth/login',
      auth: false,
      body: {
        'email': email,
        'password': password,
      },
    );

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', data['access_token']);
  }

  // 🔥 текущий пользователь
  Future<Map<String, dynamic>> getMe() async {
    return await apiClient.get('/auth/me');
  }

  // 🔥 logout
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }
}