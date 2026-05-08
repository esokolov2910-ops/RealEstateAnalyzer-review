import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/app_drawer.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String name = '';
  bool notifications = true;
  bool darkTheme = true;

  final TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadSettings();
  }

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      name = prefs.getString('name') ?? 'Пользователь';
      notifications = prefs.getBool('notifications') ?? true;
      darkTheme = prefs.getBool('darkTheme') ?? true;
      controller.text = name;
    });
  }

  Future<void> saveSettings() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('name', controller.text);
    await prefs.setBool('notifications', notifications);
    await prefs.setBool('darkTheme', darkTheme);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Настройки сохранены')),
    );
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121216),
      drawer: const AppDrawer(current: DrawerSection.settings),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6F6F72),
        title: const Text('Настройки'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 👤 Имя
            TextField(
              controller: controller,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'Имя',
                labelStyle: const TextStyle(color: Colors.white70),
                filled: true,
                fillColor: const Color(0xFF2A2A2A),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 🔔 Уведомления
            SwitchListTile(
              title: const Text('Уведомления',
                  style: TextStyle(color: Colors.white)),
              value: notifications,
              onChanged: (val) {
                setState(() {
                  notifications = val;
                });
              },
            ),

            // 🌙 Тема
            SwitchListTile(
              title: const Text('Тёмная тема',
                  style: TextStyle(color: Colors.white)),
              value: darkTheme,
              onChanged: (val) {
                setState(() {
                  darkTheme = val;
                });
              },
            ),

            const SizedBox(height: 20),

            // 💾 Сохранить
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saveSettings,
                child: const Text('Сохранить'),
              ),
            ),

            const SizedBox(height: 20),

            // 🚪 Выйти
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: logout,
                child: const Text('Выйти'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
