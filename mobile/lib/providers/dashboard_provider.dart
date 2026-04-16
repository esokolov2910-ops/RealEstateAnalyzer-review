import 'package:flutter/material.dart';
import 'package:mobile/services/dashboard_service.dart';

class DashboardProvider extends ChangeNotifier {
  final DashboardService service = DashboardService();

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
      print(e);
    }

    isLoading = false;
    notifyListeners();
  }
}