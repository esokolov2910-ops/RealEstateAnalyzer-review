import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/presentation/screens/upload_screen.dart';

void main() {
  testWidgets('Отображается кнопка загрузки', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: UploadScreen(),
      ),
    );

    expect(find.text('Загрузить документ'), findsOneWidget);
  });
}
