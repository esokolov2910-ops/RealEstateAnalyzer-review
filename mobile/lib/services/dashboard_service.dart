import 'package:mobile/services/api_client.dart';

class DashboardService {
  final ApiClient apiClient;

  DashboardService({ApiClient? apiClient})
      : apiClient = apiClient ?? ApiClient();

  // 📊 статистика
  Future<Map<String, dynamic>> getStats() async {
    return await apiClient.get('/dashboard/stats');
  }

  // 📄 последние документы
  Future<List<dynamic>> getRecentDocuments() async {
    return await apiClient.get('/documents/recent');
  }

  // 📄 список документов (с фильтрами)
  Future<Map<String, dynamic>> getDocuments({
    String? search,
    String? status,
    String sortBy = 'date',
    int limit = 10,
    int offset = 0,
  }) async {
    final query = {
      'sort_by': sortBy,
      'limit': '$limit',
      'offset': '$offset',
      if (search != null && search.isNotEmpty) 'search': search,
      if (status != null && status != 'all') 'status': status,
    };

    return await apiClient.get('/documents', query: query);
  }

  // ⚠️ риски (без авторизации)
  Future<List<dynamic>> getRisks() async {
    return await apiClient.get('/risks'); // БЕЗ auth:false
  }
}
