import 'package:flutter/material.dart';
import 'presentation/screens/document_list_page.dart';
import 'presentation/screens/login_screen.dart';
import 'presentation/screens/upload_screen.dart';
import 'presentation/screens/analysis_result_screen.dart';
import 'package:provider/provider.dart';
import 'providers/document_provider.dart';
import 'providers/dashboard_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DocumentProvider()),
        ChangeNotifierProvider(create: (_) => DashboardProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'RealEstate Analyzer',
        theme: ThemeData(
          fontFamily: 'Roboto',
          scaffoldBackgroundColor: const Color(0xFF121216),
        ),
        home: LoginScreen(),
        // home: const UploadScreen(),
        // home: const AnalysisResultScreen(),
        routes: {
          '/upload': (context) => UploadScreen(),
        });
  }
}
