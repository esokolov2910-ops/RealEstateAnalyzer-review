import 'package:sqflite/sqflite.dart';
import '../../core/database/database_helper.dart';
import '../models/document_model.dart';

class DocumentLocalDataSource {
  final DatabaseHelper databaseHelper;

  DocumentLocalDataSource({required this.databaseHelper});

  Future<int> insertDocument(DocumentModel document) async {
    final db = await databaseHelper.database;
    return await db.insert(
      'documents',
      document.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<DocumentModel>> getAllDocuments() async {
    final db = await databaseHelper.database;
    final result = await db.query(
      'documents',
      orderBy: 'id DESC',
    );

    return result.map((map) => DocumentModel.fromMap(map)).toList();
  }

  Future<DocumentModel?> getDocumentById(int id) async {
    final db = await databaseHelper.database;
    final result = await db.query(
      'documents',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (result.isEmpty) return null;
    return DocumentModel.fromMap(result.first);
  }

  Future<int> updateDocument(DocumentModel document) async {
    final db = await databaseHelper.database;
    return await db.update(
      'documents',
      document.toMap(),
      where: 'id = ?',
      whereArgs: [document.id],
    );
  }

  Future<int> deleteDocument(int id) async {
    final db = await databaseHelper.database;
    return await db.delete(
      'documents',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
