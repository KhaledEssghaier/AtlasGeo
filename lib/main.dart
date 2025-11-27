import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'services/appwrite_service.dart';

void main() {
  // Initialiser Appwrite
  WidgetsFlutterBinding.ensureInitialized();
  AppwriteService().initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Atlas Géographique',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2196F3),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
