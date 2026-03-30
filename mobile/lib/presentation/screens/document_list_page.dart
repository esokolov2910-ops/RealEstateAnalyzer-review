import 'package:flutter/material.dart';

import '../../domain/models/document.dart';
import '../../data/repository_impl/document_repository_impl.dart';
import '../../data/datasources/document_local_data_source.dart';
import '../../core/database/database_helper.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../data/ocr_repository.dart';
import 'document_card.dart';
class DocumentListPage extends StatefulWidget {
  const DocumentListPage({super.key});

  @override
  State<DocumentListPage> createState() => _DocumentListPageState();
}

class _DocumentListPageState extends State<DocumentListPage> {
  late final DocumentRepositoryImpl repository;

  List<RealEstateDocument> documents = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    repository = DocumentRepositoryImpl(
      dataSource: DocumentLocalDataSource(
        databaseHelper: DatabaseHelper.instance,
      ),
    );

    loadDocuments();
  }

  Future<void> loadDocuments() async {
    final result = await repository.getDocuments();

    setState(() {
      documents = result;
      isLoading = false;
    });
  }

  Future<void> addDocumentFromOCR(Map<String, dynamic> ocrData) async {
    final newDoc = RealEstateDocument(
      title: 'Документ',

      address: ocrData['ADDRESS'] ?? '',

      // 🔥 ВАЖНО
      ownerName: ocrData['BUYER_NAME'] ?? '',

      // 🔥 ВАЖНО
      area: double.tryParse(ocrData['AREA'] ?? '0') ?? 0,

      cadastralNumber: extractCadastral(ocrData['ADDRESS'] ?? ''),

      createdAt: DateTime.now(),
    );

    await repository.addDocument(newDoc);
    await loadDocuments();
  }
  String extractCadastral(String text) {
  final regex = RegExp(r'\d{2}:\d{2}:\d+:\d+');
  final match = regex.firstMatch(text);
  return match?.group(0) ?? '';
}
  Future<void> deleteDocument(int id) async {
    await repository.deleteDocument(id);
    await loadDocuments();
  }
  Future<void> scanAndAddDocument() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked == null) return;

    final repoOCR = OcrRepository();
    final result = await repoOCR.processImage(File(picked.path));

    final entities = result['entities'];

    await addDocumentFromOCR(entities);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
                title: const Text('Документы'),
                backgroundColor: Colors.deepPurple,
              ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : documents.isEmpty
              ? const Center(child: Text('Нет документов'))
              : ListView.builder(
                  itemCount: documents.length,
                  itemBuilder: (context, index) {
                    final doc = documents[index];

                    return Card(
  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(16),
  ),
  elevation: 6,
  color: Colors.white,
  child: Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // 🔥 Заголовок
        Text(
          doc.title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        // 📍 Адрес
        Row(
          children: [
            Icon(Icons.location_on, color: Colors.deepPurple, size: 18),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                doc.address,
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        // 🏠 Кадастровый
        Row(
          children: [
            Icon(Icons.home, color: Colors.deepPurple, size: 18),
            const SizedBox(width: 8),
            Text(
              doc.cadastralNumber,
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),

        const SizedBox(height: 8),

        // 👤 Владелец
        Row(
          children: [
            Icon(Icons.person, color: Colors.deepPurple, size: 18),
            const SizedBox(width: 8),
            Text(doc.ownerName),
          ],
        ),

        const SizedBox(height: 12),

        // 🔥 Кнопка удалить
        Align(
          alignment: Alignment.centerRight,
          child: IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => deleteDocument(doc.id!),
          ),
        ),
      ],
    ),
  ),
);
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: scanAndAddDocument,
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add),
      ),
    );
  }
}