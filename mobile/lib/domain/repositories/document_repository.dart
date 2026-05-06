import '../models/document.dart';

abstract class DocumentRepository {
  Future<List<RealEstateDocument>> getDocuments();
  Future<void> addDocument(RealEstateDocument doc);
  Future<void> deleteDocument(int id);
}
