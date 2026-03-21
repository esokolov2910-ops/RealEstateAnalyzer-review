import 'package:flutter/material.dart';

import '../../domain/models/document.dart';
import '../../data/repository_impl/document_repository_impl.dart';
import '../../data/datasources/document_local_data_source.dart';
import '../../core/database/database_helper.dart';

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

  Future<void> addDocument() async {
    final newDoc = RealEstateDocument(
      title: 'Новый документ',
      address: 'Адрес',
      cadastralNumber: '123',
      area: 50,
      ownerName: 'Иван',
      createdAt: DateTime.now(),
    );

    await repository.addDocument(newDoc);
    await loadDocuments();
  }

  Future<void> deleteDocument(int id) async {
    await repository.deleteDocument(id);
    await loadDocuments();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Документы')),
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