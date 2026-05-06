import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/presentation/screens/settings_screen.dart';

void main() {
  testWidgets('Отображается экран настроек', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SettingsScreen(),
      ),
    );

    expect(find.text('Настройки'), findsOneWidget);
  });
}
