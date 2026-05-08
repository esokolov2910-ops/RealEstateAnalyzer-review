import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobile/providers/dashboard_provider.dart';
import 'package:mobile/presentation/widgets/app_drawer.dart';
import 'document_list_page.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await Future.delayed(Duration.zero);

    if (!mounted) return;

    Provider.of<DashboardProvider>(
      context,
      listen: false,
    ).loadDashboard();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFF121216),
      drawer: const AppDrawer(current: DrawerSection.dashboard),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6F6F72),
        title: const Text('Dashboard'),
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () => provider.loadDashboard(),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // 📊 СТАТИСТИКА
                    Row(
                      children: [
                        _statCard(
                            'Документы', provider.stats['total_documents']),
                        _statCard('Риски', provider.stats['total_risks']),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // 📄 ПОСЛЕДНИЕ ДОКИ
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6C6C6C),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        children: [
                          const Text('Последние документы',
                              style: TextStyle(color: Colors.white)),
                          const SizedBox(height: 10),
                          ...provider.recentDocs.map((doc) {
                            return Row(
                              children: [
                                Expanded(
                                    child: Text(doc['filename'],
                                        style: const TextStyle(
                                            color: Colors.white))),
                                Text(doc['created_at'],
                                    style:
                                        const TextStyle(color: Colors.white)),
                              ],
                            );
                          }),
                          const SizedBox(height: 10),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const DocumentListPage()),
                              );
                            },
                            child: const Text('Все документы'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _statCard(String title, dynamic value) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF4D4D4D),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(title, style: const TextStyle(color: Colors.white)),
            Text('$value',
                style: const TextStyle(color: Colors.white, fontSize: 22)),
          ],
        ),
      ),
    );
  }
}
