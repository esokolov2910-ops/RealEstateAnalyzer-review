import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/presentation/screens/login_screen.dart';

void main() {
  testWidgets('Отображается экран логина', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: LoginScreen(),
      ),
    );

    expect(find.byType(ElevatedButton), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));
  });
}
