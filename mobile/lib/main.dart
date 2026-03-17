import 'package:flutter/material.dart';
import 'core/database/database_helper.dart';
import 'data/datasources/document_local_data_source.dart';
import 'data/models/document_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: DocumentListPage(),
    );
  }
}

class DocumentListPage extends StatefulWidget {
  const DocumentListPage({super.key});

  @override
  State<DocumentListPage> createState() => _DocumentListPageState();
}

class _DocumentListPageState extends State<DocumentListPage> {
  final dataSource = DocumentLocalDataSource(
    databaseHelper: DatabaseHelper.instance,
  );

  List<DocumentModel> documents = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadDocuments();
  }

  Future<void> loadDocuments() async {
    final result = await dataSource.getAllDocuments();
    setState(() {
      documents = result;
      isLoading = false;
    });
  }

  Future<void> addDocument() async {
    final newDoc = DocumentModel(
      title: 'Новый документ',
      address: 'Адрес',
      cadastralNumber: '123',
      area: 50,
      ownerName: 'Иван',
      createdAt: DateTime.now().toIso8601String(),
    );

    await dataSource.insertDocument(newDoc);
    await loadDocuments();
  }

  Future<void> deleteDocument(int id) async {
    await dataSource.deleteDocument(id);
    await loadDocuments();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Документы'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : documents.isEmpty
              ? const Center(child: Text('Нет документов'))
              : ListView.builder(
                  itemCount: documents.length,
                  itemBuilder: (context, index) {
                    final doc = documents[index];
                    return ListTile(
                      title: Text(doc.title),
                      subtitle: Text(doc.address),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => deleteDocument(doc.id!),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: addDocument,
        child: const Icon(Icons.add),
      ),
    );
  }
}