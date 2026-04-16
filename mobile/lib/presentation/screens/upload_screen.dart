import 'package:flutter/material.dart';
import 'analysis_result_screen.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import '../../data/ocr_repository.dart';
import 'package:mobile/presentation/widgets/app_drawer.dart';
class UploadScreen extends StatelessWidget {
  const UploadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(current: DrawerSection.upload),
      
      backgroundColor: const Color(0xFF121216),
      appBar: AppBar(
        
        backgroundColor: const Color(0xFF6B6B6B),
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () {
              if (Scaffold.of(context).isDrawerOpen) {
                Navigator.pop(context);
              } else {
                Scaffold.of(context).openDrawer();
              }
            }
          ),
        ),
        title: const Text(
          'Загрузка документов',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        centerTitle: true,
        
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.person, color: Colors.white),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            const Text(
              'Загрузите документы недвижимости\nдля автоматического анализа',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 22),

            // 📦 Блок загрузки
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFBFBFBF),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 14),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black45),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.download_for_offline_outlined,
                      size: 78,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Нажмите для\nвыбора файлов',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // 🚀 КНОПКА С LOADER
                    ElevatedButton(
                      onPressed: () async {
                        final picker = ImagePicker();

                        final picked = await picker.pickImage(
                          source: ImageSource.gallery,
                        );

                        if (picked == null) return;

                        final file = File(picked.path);
                        final repo = OcrRepository();

                        // 🔥 ПОКАЗЫВАЕМ LOADER
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (_) => const Center(
                            child: CircularProgressIndicator(),
                          ),
                        );

                        try {
                          final result = await repo.processImage(file);

                          Navigator.pop(context); // ❗ закрываем loader

                          if (result['entities'] == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Ошибка анализа')),
                            );
                            return;
                          }

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  AnalysisResultScreen(data: result),
                            ),
                          );
                        } catch (e) {
                          Navigator.pop(context); // ❗ закрываем loader
                          print(e);

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Ошибка загрузки документа'),
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                      ),
                      child: const Text(
                        'Загрузить документ',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),

                    const SizedBox(height: 18),
                    const Text(
                      'Поддерживаемые\nформаты: PDF, JPG, PNG\n(Mac. 10MB)',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 22),

            const Text(
              'Шаг 1',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.w300,
              ),
            ),
            const Text(
              'Загрузите документ недвижимости',
              style: TextStyle(color: Colors.white70, fontSize: 18),
            ),

            const SizedBox(height: 14),

            const Text(
              'Шаг 2',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.w300,
              ),
            ),
            const Text(
              'AI извлекет структурированные данные',
              style: TextStyle(color: Colors.white70, fontSize: 18),
            ),

            const SizedBox(height: 14),

            const Text(
              'Шаг 3',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.w300,
              ),
            ),
            const Text(
              'Просмотрите результаты и риски',
              style: TextStyle(color: Colors.white70, fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
