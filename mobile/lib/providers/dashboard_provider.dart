import 'package:flutter/material.dart';
import 'package:mobile/services/dashboard_service.dart';

class DashboardProvider extends ChangeNotifier {
  final DashboardService service;

  DashboardProvider({DashboardService? service})
      : service = service ?? DashboardService();

  Map<String, dynamic> stats = {};
  List recentDocs = [];

  bool isLoading = false;

  Future<void> loadDashboard() async {
    isLoading = true;
    notifyListeners();

    try {
      stats = await service.getStats();
      recentDocs = await service.getRecentDocuments();
    } catch (e) {
      debugPrint('DASHBOARD ERROR: $e');
    }

    isLoading = false;
    notifyListeners();
  }
}
