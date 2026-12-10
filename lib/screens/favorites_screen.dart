import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/database_service.dart';
import '../widgets/app_states.dart';
import '../widgets/product_card.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late Future<List<Product>> _future;

  @override
  void initState() {
    super.initState();
    _future = DatabaseService.instance.getFavorites();
  }

  void _reload() =>
      setState(() => _future = DatabaseService.instance.getFavorites());

  Future<void> _remove(Product p) async {
    await DatabaseService.instance.setFavorite(p, false);
    _reload();
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<List<Product>>(
    future: _future,
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const LoadingState(message: 'Cargando favoritos...');
      }
      if (snapshot.hasError) {
        return ErrorState(
          message: 'No se pudieron cargar tus favoritos.',
          onRetry: _reload,
        );
      }
      final items = snapshot.data ?? [];
      if (items.isEmpty) {
        return const EmptyState(
          message: 'Aún no tienes favoritos. Usa el corazón de un producto.',
        );
      }
      return ListView(padding: const EdgeInsets.all(16), children: [
        const Text('Tus productos guardados',
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        ...items.map((p) => ProductCard(
          product: p,
          onFavorite: () => _remove(p),
        )),
      ]);
    },
  );
}
