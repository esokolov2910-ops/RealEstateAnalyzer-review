import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/data/repository_impl/document_repository_impl.dart';
import 'package:mobile/data/network/network_info.dart';
import 'package:mobile/data/datasources/document_local_data_source.dart';
import 'package:mobile/core/database/database_helper.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class FakeNetworkInfo extends NetworkInfo {
  final bool connected;

  FakeNetworkInfo(this.connected);

  @override
  Future<bool> get isConnected async => connected;
}

void main() {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
  late DocumentRepositoryImpl repository;

  setUp(() {
    repository = DocumentRepositoryImpl(
      dataSource: DocumentLocalDataSource(
        databaseHelper: DatabaseHelper.instance,
      ),
      networkInfo: FakeNetworkInfo(false), // имитируем оффлайн
    );
  });

  test(
    'Должен возвращать локальные документы при отсутствии интернета',
    () async {
      final docs = await repository.getDocuments();

      expect(docs, isNotNull);
    },
    skip: true,
  );
}
