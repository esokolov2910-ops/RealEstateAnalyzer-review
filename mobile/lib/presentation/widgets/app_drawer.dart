import 'package:flutter/material.dart';
import 'package:mobile/data/auth_service.dart';
import 'package:mobile/presentation/screens/upload_screen.dart';
import 'package:mobile/presentation/screens/dashboard_screen.dart';
import 'package:mobile/presentation/screens/document_list_page.dart';
class AppDrawer extends StatefulWidget {
  final DrawerSection current;

  const AppDrawer({
    super.key,
    required this.current,
  });

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}
enum DrawerSection {
  dashboard,
  upload,
  documents,
  reports,
  risks,
  settings,
}
class _AppDrawerState extends State<AppDrawer> {
  String userName = 'Пользователь';
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> loadUser() async {
    try {
      final user = await AuthService().getMe();
      setState(() {
        userName = user['name'] ?? 'Пользователь';
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        userName = 'Пользователь';
        isLoading = false;
      });
    }
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool selected = false,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFF4E4E4E) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.white),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        onTap: onTap,
      ),
    );
  }

  void _showStub(BuildContext context, String title) {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$title — пока заглушка')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 320,
        decoration: const BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(36),
            bottomRight: Radius.circular(36),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'RealEstate\nAnalyzer',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        height: 0.95,
                      ),
                    ),
                    Icon(Icons.menu, color: Colors.white, size: 32),
                  ],
                ),
                const SizedBox(height: 22),
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 88,
                        height: 88,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white70, width: 2),
                        ),
                        child: const Icon(
                          Icons.person,
                          color: Colors.white,
                          size: 52,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        isLoading ? 'Загрузка...' : userName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  height: 1,
                  color: Colors.white24,
                ),
                const SizedBox(height: 16),
                _buildMenuItem(
                  icon: Icons.dashboard_outlined,
                  title: 'Панель управления',
                  selected: widget.current == DrawerSection.dashboard,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const DashboardScreen()),
                    );
                  },
                ),
                _buildMenuItem(
                  icon: Icons.download_outlined,
                  title: 'Загрузка документов',
                  selected: widget.current == DrawerSection.upload,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const UploadScreen()),
                    );
                  },
                ),
                _buildMenuItem(
                  icon: Icons.description_outlined,
                  title: 'Документы',
                  selected: widget.current == DrawerSection.documents,
                  onTap: () {
                    Navigator.pop(context);

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const DocumentListPage(),
                      ),
                    );
                  },
                ),
                _buildMenuItem(
                  icon: Icons.insert_chart_outlined,
                  title: 'Отчеты',
                  onTap: () => _showStub(context, 'Отчеты'),
                ),
                _buildMenuItem(
                  icon: Icons.warning_amber_rounded,
                  title: 'Риски',
                  onTap: () => _showStub(context, 'Риски'),
                ),
                _buildMenuItem(
                  icon: Icons.settings_outlined,
                  title: 'Настройки',
                  onTap: () => _showStub(context, 'Настройки'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}