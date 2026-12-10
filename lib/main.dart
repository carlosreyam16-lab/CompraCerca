import 'package:flutter/material.dart' as material;
import 'screens/main_screen.dart';

Future<void> main() async {
  material.WidgetsFlutterBinding.ensureInitialized();
  material.runApp(const CompraCercaApp());
}

class CompraCercaApp extends material.StatelessWidget {
  const CompraCercaApp({super.key});

  @override
  material.Widget build(material.BuildContext context) {
    return material.MaterialApp(
      title: 'CompraCerca',
      debugShowCheckedModeBanner: false,
      theme: material.ThemeData(
        useMaterial3: true,
        colorScheme: material.ColorScheme.fromSeed(
          seedColor: const material.Color(0xFF0866E8),
        ),
        scaffoldBackgroundColor: const material.Color(0xFFF7F9FF),
        appBarTheme: const material.AppBarTheme(
          backgroundColor: material.Color(0xFFF7F9FF),
          foregroundColor: material.Color(0xFF10234B),
        ),
      ),
      home: const MainScreen(),
    );
  }
}
