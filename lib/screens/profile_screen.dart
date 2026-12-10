import 'package:flutter/material.dart';

import '../services/database_service.dart';
import '../widgets/app_states.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late Future<Map<String, int>> _future;

  @override
  void initState() {
    super.initState();
    _future = DatabaseService.instance.getSummary();
  }

  void _retry() => setState(() => _future = DatabaseService.instance.getSummary());

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(22),
    children: [
      const SizedBox(height: 20),
      const CircleAvatar(
        radius: 44,
        backgroundColor: Color(0xFFE5F0FF),
        child: Icon(Icons.person, size: 52, color: Color(0xFF0866E8)),
      ),
      const SizedBox(height: 14),
      const Text('Bienvenido a CompraCerca',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      const Text(
        'Encuentra productos y descubre comercios de tu zona.',
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.blueGrey)),
      const SizedBox(height: 24),
      FutureBuilder<Map<String, int>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingState(message: 'Cargando resumen...');
          }
          if (snapshot.hasError) {
            return ErrorState(
              message: 'No se pudo cargar el resumen.',
              onRetry: _retry);
          }
          final data = snapshot.data ?? {};
          return Row(children: [
            Expanded(child: _summary(
              'Productos', '${data['products'] ?? 0}', Icons.shopping_bag)),
            const SizedBox(width: 12),
            Expanded(child: _summary(
              'Favoritos', '${data['favorites'] ?? 0}', Icons.favorite)),
          ]);
        },
      ),
      const SizedBox(height: 22),
      const Card(
        color: Colors.white,
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Acerca de CompraCerca',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text(
                'CompraCerca es una aplicación demostrativa para consultar '
                'productos, administrar un catálogo propio y guardar favoritos. '
                'Su objetivo es acercar a los usuarios a los comercios locales.',
              ),
            ],
          ),
        ),
      ),
    ],
  );

  Widget _summary(String title, String value, IconData icon) => Card(
    color: Colors.white,
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(children: [
        Icon(icon, size: 28, color: const Color(0xFF0866E8)),
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(
          fontSize: 22, fontWeight: FontWeight.bold)),
        Text(title, style: const TextStyle(color: Colors.blueGrey)),
      ]),
    ),
  );
}
