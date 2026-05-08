import 'package:flutter/material.dart';
import 'analysis_result_screen.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import '../../data/ocr_repository.dart';
import 'package:mobile/presentation/widgets/app_drawer.dart';
import '../../data/repository_impl/document_repository_impl.dart';
import '../../data/datasources/document_local_data_source.dart';
import '../../data/network/network_info.dart';
import '../../core/database/database_helper.dart';
import '../../domain/models/document.dart';

final ocrRepository = OcrRepository();
final documentRepository = DocumentRepositoryImpl(
  dataSource: DocumentLocalDataSource(
    databaseHelper: DatabaseHelper.instance,
  ),
  networkInfo: NetworkInfo(),
);

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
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
              }),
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
                padding:
                    const EdgeInsets.symmetric(vertical: 28, horizontal: 14),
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
                        final navigator = Navigator.of(context);
                        final messenger = ScaffoldMessenger.of(context);

                        final picker = ImagePicker();

                        final pickedFile = await picker.pickImage(
                          source: ImageSource.gallery,
                        );

                        if (pickedFile == null) {
                          messenger.showSnackBar(
                            const SnackBar(content: Text('Файл не выбран')),
                          );
                          return;
                        }

                        final file = File(pickedFile.path);

                        try {
                          final result = await ocrRepository.processImage(file);

                          final entities = result['entities'] ?? {};

                          final document = RealEstateDocument(
                            id: null,
                            title: result['filename'] ?? 'Документ',
                            address: entities['ADDRESS'] ?? '',
                            cadastralNumber: entities['CADASTRAL_NUMBER'] ?? '',
                            area: double.tryParse(
                                  entities['AREA']?.toString() ?? '',
                                ) ??
                                0,
                            ownerName: entities['OWNER_NAME'] ?? '',
                            createdAt: DateTime.now(),
                          );

                          await documentRepository.addDocument(document);

                          navigator.push(
                            MaterialPageRoute(
                              builder: (_) =>
                                  AnalysisResultScreen(data: result),
                            ),
                          );
                        } catch (e) {
                          messenger.showSnackBar(
                            SnackBar(content: Text('Ошибка: $e')),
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
