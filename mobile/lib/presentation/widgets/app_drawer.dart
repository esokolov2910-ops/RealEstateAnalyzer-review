import 'package:flutter/material.dart';
import 'package:mobile/data/auth_service.dart';
import 'package:mobile/presentation/screens/upload_screen.dart';
import 'package:mobile/presentation/screens/dashboard_screen.dart';
import 'package:mobile/presentation/screens/document_list_page.dart';
import 'package:mobile/presentation/screens/risks_screen.dart';
import 'package:mobile/presentation/screens/settings_screen.dart';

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
    required bool selected,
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

  void _navigate(BuildContext context, Widget page) {
    Navigator.pop(context); // закрыть drawer

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => page),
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
                /// 🔥 HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'RealEstate\nAnalyzer',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        height: 0.95,
                      ),
                    ),
                    IconButton(
                      icon:
                          const Icon(Icons.menu, color: Colors.white, size: 32),
                      onPressed: () {
                        Navigator.pop(context); // закрытие drawer
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 22),

                /// 👤 USER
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

                Container(height: 1, color: Colors.white24),

                const SizedBox(height: 16),

                /// 📊 DASHBOARD
                _buildMenuItem(
                  icon: Icons.dashboard_outlined,
                  title: 'Панель управления',
                  selected: widget.current == DrawerSection.dashboard,
                  onTap: () => _navigate(context, const DashboardScreen()),
                ),

                /// 📥 UPLOAD
                _buildMenuItem(
                  icon: Icons.download_outlined,
                  title: 'Загрузка документов',
                  selected: widget.current == DrawerSection.upload,
                  onTap: () => _navigate(context, const UploadScreen()),
                ),

                /// 📄 DOCUMENTS
                _buildMenuItem(
                  icon: Icons.description_outlined,
                  title: 'Документы',
                  selected: widget.current == DrawerSection.documents,
                  onTap: () => _navigate(context, const DocumentListPage()),
                ),

                /// ⚠️ RISKS
                _buildMenuItem(
                  icon: Icons.warning_amber_rounded,
                  title: 'Риски',
                  selected: widget.current == DrawerSection.risks,
                  onTap: () => _navigate(context, const RisksScreen()),
                ),

                /// ⚙️ SETTINGS
                _buildMenuItem(
                  icon: Icons.settings_outlined,
                  title: 'Настройки',
                  selected: widget.current == DrawerSection.settings,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const SettingsScreen()),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
