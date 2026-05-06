import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/domain/models/document.dart';

void main() {
  test('DocumentModel создаётся корректно', () {
    final doc = RealEstateDocument(
      id: 1,
      title: 'Test',
      address: 'Address',
      cadastralNumber: '123',
      area: 50,
      ownerName: 'Owner',
      createdAt: DateTime.now(),
    );

    expect(doc.title, 'Test');
    expect(doc.area, 50);
  });
  test('Document fields are accessible', () {
    final doc = RealEstateDocument(
      id: 1,
      title: 'Contract',
      address: 'Moscow',
      cadastralNumber: '123',
      area: 45,
      ownerName: 'Ivan',
      createdAt: DateTime.now(),
    );

    expect(doc.id, 1);
    expect(doc.address, 'Moscow');
    expect(doc.cadastralNumber, '123');
  });
}
