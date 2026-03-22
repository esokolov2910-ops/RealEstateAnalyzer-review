import '../../domain/models/document.dart';
import '../../domain/repositories/document_repository.dart';
import '../datasources/document_local_data_source.dart';
import '../models/document_model.dart';

class DocumentRepositoryImpl implements DocumentRepository {
  final DocumentLocalDataSource dataSource;

  DocumentRepositoryImpl({required this.dataSource});

  @override
  Future<List<RealEstateDocument>> getDocuments() async {
    final models = await dataSource.getAllDocuments();

    return models.map((m) => _mapToDomain(m)).toList();
  }

  @override
  Future<void> addDocument(RealEstateDocument doc) async {
    final model = _mapToModel(doc);
    await dataSource.insertDocument(model);
  }

  @override
  Future<void> deleteDocument(int id) async {
    await dataSource.deleteDocument(id);
  }

  // 🔥 МАППИНГИ (самое важное)

  RealEstateDocument _mapToDomain(DocumentModel m) {
    return RealEstateDocument(
      id: m.id,
      title: m.title,
      address: m.address,
      cadastralNumber: m.cadastralNumber,
      area: m.area,
      ownerName: m.ownerName,
      createdAt: DateTime.parse(m.createdAt),
    );
  }

  DocumentModel _mapToModel(RealEstateDocument d) {
    return DocumentModel(
      id: d.id,
      title: d.title,
      address: d.address,
      cadastralNumber: d.cadastralNumber,
      area: d.area,
      ownerName: d.ownerName,
      createdAt: d.createdAt.toIso8601String(),
    );
  }
}