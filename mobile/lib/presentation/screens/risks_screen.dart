import 'package:flutter/material.dart';
import 'package:mobile/services/dashboard_service.dart';
import '../widgets/app_drawer.dart';

class RisksScreen extends StatefulWidget {
  const RisksScreen({super.key});

  @override
  State<RisksScreen> createState() => _RisksScreenState();
}

class _RisksScreenState extends State<RisksScreen> {
  final service = DashboardService();
  List risks = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadRisks();
  }

  Future<void> loadRisks() async {
    try {
      final data = await service.getRisks();

      if (!mounted) return;

      setState(() {
        risks = data;
        isLoading = false;
      });
    } catch (e) {
      debugPrint('ERROR LOAD RISKS: $e');

      if (!mounted) return;

      setState(() {
        risks = [];
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Ошибка загрузки рисков: $e')),
      );
    }
  }

  Color getColor(String level) {
    switch (level) {
      case 'critical':
        return Colors.red;
      case 'warning':
        return Colors.orange;
      default:
        return Colors.green;
    }
  }

  IconData getIcon(String level) {
    switch (level) {
      case 'critical':
        return Icons.error;
      case 'warning':
        return Icons.warning;
      default:
        return Icons.check;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121216),
      drawer: const AppDrawer(current: DrawerSection.risks),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6F6F72),
        title: const Text('Риски'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: risks.length,
              itemBuilder: (context, index) {
                final risk = risks[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(16),
                    border:
                        Border.all(color: getColor(risk['level']), width: 2),
                  ),
                  child: Row(
                    children: [
                      Icon(getIcon(risk['level']),
                          color: getColor(risk['level'])),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(risk['title'],
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            const SizedBox(height: 6),
                            Text(risk['description']),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
