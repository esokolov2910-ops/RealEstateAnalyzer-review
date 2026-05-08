import 'package:flutter/material.dart';
import 'package:mobile/services/dashboard_service.dart';

class DocumentProvider extends ChangeNotifier {
  final DashboardService service;

  DocumentProvider({DashboardService? service})
      : service = service ?? DashboardService();

  List documents = [];
  int total = 0;

  bool isLoading = false;

  String searchQuery = '';
  String selectedStatus = 'all';
  String sortBy = 'date';

  int limit = 10;
  int offset = 0;

  Future<void> loadDocuments() async {
    isLoading = true;
    notifyListeners();

    try {
      final data = await service.getDocuments(
        search: searchQuery,
        status: selectedStatus == 'all' ? null : selectedStatus,
        sortBy: sortBy,
        limit: limit,
        offset: offset,
      );

      documents = data['items'] ?? [];
      total = data['total'] ?? 0;
    } catch (e) {
      debugPrint('LOAD DOCUMENTS ERROR: $e');
    }

    isLoading = false;
    notifyListeners();
  }

  void setSearch(String value) {
    searchQuery = value;
    offset = 0;
    loadDocuments();
  }

  void setStatus(String status) {
    selectedStatus = status;
    offset = 0;
    loadDocuments();
  }

  void setSort(String sort) {
    sortBy = sort;
    loadDocuments();
  }

  void nextPage() {
    offset += limit;
    loadDocuments();
  }

  void prevPage() {
    if (offset >= limit) {
      offset -= limit;
      loadDocuments();
    }
  }
}
