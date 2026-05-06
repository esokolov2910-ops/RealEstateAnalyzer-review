import 'package:mobile/services/dashboard_service.dart';

class FakeDashboardService extends DashboardService {
  @override
  Future<Map<String, dynamic>> getStats() async {
    return {
      'total_documents': 5,
      'total_risks': 2,
      'monthly_analyses': 3,
    };
  }

  @override
  Future<List<dynamic>> getRecentDocuments() async {
    return [
      {
        'id': 1,
        'filename': 'contract.pdf',
        'status': 'done',
        'created_at': '15.04.26',
      }
    ];
  }

  @override
  Future<Map<String, dynamic>> getDocuments({
    String? search,
    String? status,
    String sortBy = 'date',
    int limit = 10,
    int offset = 0,
  }) async {
    return {
      'total': 1,
      'items': [
        {
          'id': 1,
          'filename': 'contract.pdf',
          'status': 'done',
          'created_at': '15.04.26',
        }
      ],
    };
  }

  @override
  Future<List<dynamic>> getRisks() async {
    return [
      {
        'title': 'Тестовый риск',
        'description': 'Описание риска',
        'level': 'warning',
      }
    ];
  }
}
