import 'package:flutter/material.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class AnalysisResultScreen extends StatefulWidget {
  final Map<String, dynamic> data;

  const AnalysisResultScreen({super.key, required this.data});

  @override
  State<AnalysisResultScreen> createState() => _AnalysisResultScreenState();
}

class _AnalysisResultScreenState extends State<AnalysisResultScreen> {
  bool isEditing = false;

  late Map<String, dynamic> entities;

  final addressController = TextEditingController();
  final cadController = TextEditingController();
  final areaController = TextEditingController();
  final priceController = TextEditingController();

  @override
  void initState() {
    super.initState();

    entities = widget.data['entities'] ?? {};

    addressController.text = entities['ADDRESS'] ?? '';
    cadController.text = entities['CADASTRAL_NUMBER'] ?? '';
    areaController.text = entities['AREA'] ?? '';
    priceController.text = entities['PRICE'] ?? '';
  }

  // 📥 СКАЧАТЬ
  Future<void> downloadFile() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/result.txt');

    final content = '''
Адрес: ${addressController.text}
Кадастровый номер: ${cadController.text}
Площадь: ${areaController.text}
Стоимость: ${priceController.text}
''';

    await file.writeAsString(content);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Файл сохранён: ${file.path}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121216),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6B6B6B),
        title: const Text('Данные о документе'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // 📄 карточка
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFBFBFBF),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Icon(Icons.description, size: 50, color: Colors.white),
                  SizedBox(height: 10),
                  Text("Документ загружен",
                      style: TextStyle(color: Colors.white)),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // 📊 данные
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      buildField("Адрес", addressController),
                      buildField("Кадастровый номер", cadController),
                      buildField("Площадь", areaController),
                      buildField("Стоимость", priceController),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // 🔘 кнопки
            Row(
              children: [
                _ActionButton(
                  title: isEditing ? "сохранить" : "изменить",
                  onTap: () {
                    setState(() {
                      isEditing = !isEditing;
                    });
                  },
                ),
                _ActionButton(
                  title: "скачать",
                  onTap: downloadFile,
                ),
                _ActionButton(
                  title: "заново",
                  onTap: () {
                    Navigator.pushReplacementNamed(context, '/upload');
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: isEditing
          ? TextField(
              controller: controller,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: label,
                labelStyle: const TextStyle(color: Colors.white70),
                enabledBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                ),
              ),
            )
          : Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "$label: ${controller.text.isEmpty ? 'не найдено' : controller.text}",
                style: const TextStyle(color: Colors.white),
              ),
            ),
    );
  }
}

// 🔘 кнопка
class _ActionButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const _ActionButton({required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: OutlinedButton(
          onPressed: onTap,
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: Colors.white),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child: Text(title, style: const TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}
