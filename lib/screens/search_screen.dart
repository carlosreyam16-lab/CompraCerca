import 'package:flutter/material.dart';

import '../models/api_product.dart';
import '../models/product.dart';
import '../services/database_service.dart';
import '../services/product_api_service.dart';
import '../widgets/app_states.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, required this.onSaved});
  final VoidCallback onSaved;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _search = TextEditingController();
  final _api = ProductApiService();
  late Future<List<ApiProduct>> _future;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _future = _api.fetchProducts();
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _retry() => setState(() => _future = _api.fetchProducts());

  Future<void> _save(ApiProduct apiProduct) async {
    try {
      await DatabaseService.instance.insertProduct(Product(
        name: apiProduct.name,
        description: apiProduct.description,
        category: apiProduct.category,
        price: apiProduct.price,
        imageUrl: apiProduct.imageUrl,
      ));
      if (!mounted) return;
      widget.onSaved();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${apiProduct.name} se guardó en tu catálogo.')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo guardar el producto.')),
      );
    }
  }

  Widget _tile(ApiProduct item) => Card(
    color: Colors.white,
    margin: const EdgeInsets.only(bottom: 10),
    child: ListTile(
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: SizedBox(width: 54, height: 54,
          child: Image.network(item.imageUrl, fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const ColoredBox(
              color: Color(0xFFEAF2FF),
              child: Icon(Icons.shopping_bag, color: Color(0xFF0866E8)),
            ),
          ),
        ),
      ),
      title: Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text('${item.category} • S/ ${item.price.toStringAsFixed(2)}'),
      trailing: IconButton(
        onPressed: () => _save(item),
        tooltip: 'Guardar en SQLite',
        icon: const Icon(Icons.add_circle, color: Color(0xFF0866E8)),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => Column(children: [
    Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: _search,
        onChanged: (v) => setState(() => _query = v),
        decoration: const InputDecoration(
          hintText: 'Buscar productos en el catálogo...',
          prefixIcon: Icon(Icons.search)),
      ),
    ),
    Expanded(
      child: FutureBuilder<List<ApiProduct>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingState(message: 'Consultando la API REST...');
          }
          if (snapshot.hasError) {
            return ErrorState(
              message: 'No hay conexión con el catálogo. Comprueba Internet.',
              onRetry: _retry,
            );
          }
          final items = (snapshot.data ?? []).where((item) =>
            item.name.toLowerCase().contains(_query.toLowerCase()) ||
            item.category.toLowerCase().contains(_query.toLowerCase())).toList();

          if (items.isEmpty) {
            return const EmptyState(
              message: 'No se encontraron productos para esa búsqueda.',
            );
          }

          return ListView(padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              const Text('Catálogo en línea',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              ...items.map(_tile),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Catálogo de demostración consultado por Internet. '
                  'Pulsa + para guardar un producto en tu base local.',
                  style: TextStyle(fontSize: 12, color: Colors.blueGrey),
                ),
              ),
            ],
          );
        },
      ),
    ),
  ]);
}
