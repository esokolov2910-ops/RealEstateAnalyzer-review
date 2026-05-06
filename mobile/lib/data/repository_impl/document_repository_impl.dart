import '../../domain/models/document.dart';
import '../../domain/repositories/document_repository.dart';
import '../datasources/document_local_data_source.dart';
import '../models/document_model.dart';
import '../network/network_info.dart';

class DocumentRepositoryImpl implements DocumentRepository {
  final DocumentLocalDataSource dataSource;
  final NetworkInfo networkInfo;

  DocumentRepositoryImpl({
    required this.dataSource,
    required this.networkInfo,
  });

  @override
  Future<List<RealEstateDocument>> getDocuments() async {
    final hasInternet = await networkInfo.isConnected;

    if (!hasInternet) {
      final localModels = await dataSource.getAllDocuments();
      return localModels.map((m) => _mapToDomain(m)).toList();
    }

    try {
      // Пока API-метода для списка можно не вызывать,
      // потому что локальная БД уже используется как кэш.
      final localModels = await dataSource.getAllDocuments();
      return localModels.map((m) => _mapToDomain(m)).toList();
    } catch (e) {
      final localModels = await dataSource.getAllDocuments();
      return localModels.map((m) => _mapToDomain(m)).toList();
    }
  }

  @override
  Future<void> addDocument(RealEstateDocument doc) async {
    final hasInternet = await networkInfo.isConnected;

    final model = _mapToModel(
      doc,
      isSynced: hasInternet,
    );

    await dataSource.insertDocument(model);
  }

  @override
  Future<void> deleteDocument(int id) async {
    await dataSource.deleteDocument(id);
  }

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

  DocumentModel _mapToModel(
    RealEstateDocument d, {
    bool isSynced = true,
  }) {
    return DocumentModel(
      id: d.id,
      title: d.title,
      address: d.address,
      cadastralNumber: d.cadastralNumber,
      area: d.area,
      ownerName: d.ownerName,
      createdAt: d.createdAt.toIso8601String(),
      isSynced: isSynced,
    );
  }
}
