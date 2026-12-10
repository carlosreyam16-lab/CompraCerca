import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/database_service.dart';
import '../widgets/app_states.dart';
import '../widgets/product_card.dart';
import 'product_form_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.onChanged});
  final VoidCallback onChanged;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _search = TextEditingController();
  late Future<List<Product>> _future;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<List<Product>> _load() async {
    await DatabaseService.instance.seedIfEmpty();
    return DatabaseService.instance.getProducts();
  }

  void _reload() => setState(() => _future = _load());

  Future<void> _form([Product? product]) async {
    final saved = await Navigator.push<Product>(
      context,
      MaterialPageRoute(builder: (_) => ProductFormScreen(product: product)),
    );
    if (!mounted || saved == null) return;

    if (product == null) {
      await DatabaseService.instance.insertProduct(saved);
    } else {
      await DatabaseService.instance.updateProduct(saved);
    }
    _reload();
    widget.onChanged();
  }

  Future<void> _delete(Product product) async {
    final answer = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Confirmar eliminación'),
        content: Text('¿Deseas eliminar "${product.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (answer == true && product.id != null) {
      await DatabaseService.instance.deleteProduct(product.id!);
      _reload();
      widget.onChanged();
    }
  }

  Future<void> _favorite(Product product) async {
    await DatabaseService.instance.setFavorite(
      product, !product.isFavorite,
    );
    _reload();
    widget.onChanged();
  }

  Widget _category(String title, IconData icon, Color color) => Container(
    width: 83,
    margin: const EdgeInsets.only(right: 9),
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: const Color(0xFFE1E9FA)),
    ),
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(icon, color: color, size: 28),
      const SizedBox(height: 5),
      Text(title, textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600)),
    ]),
  );

  Widget _content(List<Product> products) {
    final filtered = products.where((p) {
      final q = _query.toLowerCase();
      return p.name.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q);
    }).toList();

    return RefreshIndicator(
      onRefresh: () async => _reload(),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 90),
        children: [
          const Row(children: [
            CircleAvatar(
              backgroundColor: Color(0xFF0866E8),
              child: Icon(Icons.shopping_bag, color: Colors.white),
            ),
            SizedBox(width: 10),
            Text.rich(TextSpan(children: [
              TextSpan(text: 'Compra', style: TextStyle(
                color: Color(0xFF0758C8), fontSize: 25,
                fontWeight: FontWeight.w900)),
              TextSpan(text: 'Cerca', style: TextStyle(
                color: Color(0xFFFF9800), fontSize: 25,
                fontWeight: FontWeight.w900)),
            ])),
          ]),
          const SizedBox(height: 16),
          TextField(
            controller: _search,
            onChanged: (v) => setState(() => _query = v),
            decoration: const InputDecoration(
              hintText: 'Buscar productos o tiendas...',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0876F9), Color(0xFF16A5E8)],
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Row(children: [
              Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Compra fácil,', style: TextStyle(
                    color: Colors.white, fontSize: 23,
                    fontWeight: FontWeight.bold)),
                  Text('rápido y cerca de ti', style: TextStyle(
                    color: Color(0xFFFFD429), fontSize: 19,
                    fontWeight: FontWeight.bold)),
                  SizedBox(height: 7),
                  Text('Descubre comercios de tu zona.',
                    style: TextStyle(color: Colors.white, fontSize: 12)),
                ],
              )),
              Icon(Icons.storefront, color: Colors.white, size: 70),
            ]),
          ),
          const SizedBox(height: 20),
          const Text('Categorías', style: TextStyle(
            fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          SizedBox(height: 88, child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _category('Ropa', Icons.checkroom, Colors.pink),
              _category('Electrónica', Icons.devices, Colors.blue),
              _category('Hogar', Icons.home, Colors.orange),
              _category('Regalos', Icons.card_giftcard, Colors.deepOrange),
              _category('Deportes', Icons.sports_soccer, Colors.green),
            ],
          )),
          const SizedBox(height: 20),
          Text('Productos destacados (${products.length})',
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          if (filtered.isEmpty)
            const EmptyState(message:
              'No se encontraron productos. Prueba otra búsqueda o registra uno.'),
          ...filtered.map((p) => ProductCard(
            product: p,
            onFavorite: () => _favorite(p),
            onEdit: () => _form(p),
            onDelete: () => _delete(p),
          )),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<List<Product>>(
    future: _future,
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const LoadingState(message: 'Cargando tus productos...');
      }
      if (snapshot.hasError) {
        return ErrorState(
          message: 'No se pudo abrir la base de datos local.',
          onRetry: _reload,
        );
      }
      return Stack(children: [
        _content(snapshot.data ?? []),
        Positioned(
          right: 18,
          bottom: 16,
          child: FloatingActionButton.extended(
            onPressed: () => _form(),
            backgroundColor: const Color(0xFFFF9D00),
            foregroundColor: Colors.white,
            icon: const Icon(Icons.add),
            label: const Text('Publicar'),
          ),
        ),
      ]);
    },
  );
}
