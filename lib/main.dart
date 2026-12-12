import 'package:flutter/material.dart';
import 'screens/main_screen.dart';
void main() { WidgetsFlutterBinding.ensureInitialized(); runApp(const DespensaApp()); }
class DespensaApp extends StatelessWidget {
  const DespensaApp({super.key});
  @override Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false, title: 'Despensa en Orden',
    theme: ThemeData(useMaterial3:true, colorScheme:ColorScheme.fromSeed(seedColor:const Color(0xFF267653)),
      scaffoldBackgroundColor:const Color(0xFFF5F7F2)),
    home:const MainScreen());
}
