import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:mobile/presentation/screens/dashboard_screen.dart';
import 'package:mobile/providers/dashboard_provider.dart';

void main() {
  testWidgets('Dashboard screen отображается', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => DashboardProvider(),
        child: const MaterialApp(
          home: DashboardScreen(),
        ),
      ),
    );

    expect(find.byType(DashboardScreen), findsOneWidget);
  });
}
