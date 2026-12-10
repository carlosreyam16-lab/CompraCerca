import 'package:flutter/material.dart';

import '../models/product.dart';

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({super.key, this.product});
  final Product? product;

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _description;
  late final TextEditingController _price;
  String _category = 'Ropa';

  final List<String> _categories = [
    'Ropa', 'Electrónica', 'Hogar', 'Regalos', 'Deportes', 'Otros',
  ];

  @override
  void initState() {
    super.initState();
    final p = widget.product;
    _name = TextEditingController(text: p?.name ?? '');
    _description = TextEditingController(text: p?.description ?? '');
    _price = TextEditingController(
      text: p == null ? '' : p.price.toStringAsFixed(2),
    );
    _category = p?.category ?? 'Ropa';
    if (!_categories.contains(_category)) _category = 'Otros';
  }

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    _price.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final value = double.parse(_price.text.trim().replaceAll(',', '.'));
    Navigator.pop(context, Product(
      id: widget.product?.id,
      name: _name.text.trim(),
      description: _description.text.trim(),
      category: _category,
      price: value,
      imageUrl: widget.product?.imageUrl ?? '',
      isFavorite: widget.product?.isFavorite ?? false,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.product != null;
    return Scaffold(
      appBar: AppBar(title: Text(editing ? 'Editar producto' : 'Registrar producto')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text('Información del producto',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
            const SizedBox(height: 18),
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(
                labelText: 'Nombre del producto',
                prefixIcon: Icon(Icons.shopping_bag_outlined)),
              validator: (v) {
                if (v == null || v.trim().length < 3) {
                  return 'Escribe un nombre de al menos 3 caracteres.';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _description,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Descripción',
                alignLabelWithHint: true,
                prefixIcon: Icon(Icons.description_outlined)),
              validator: (v) => v == null || v.trim().isEmpty
                  ? 'Escribe una descripción.' : null,
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              value: _category,
              decoration: const InputDecoration(
                labelText: 'Categoría',
                prefixIcon: Icon(Icons.category_outlined)),
              items: _categories.map((c) =>
                DropdownMenuItem(value: c, child: Text(c))).toList(),
              onChanged: (v) {
                if (v != null) setState(() => _category = v);
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _price,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Precio (S/)',
                prefixIcon: Icon(Icons.payments_outlined)),
              validator: (v) {
                final number = double.tryParse(
                  (v ?? '').trim().replaceAll(',', '.'));
                if (number == null || number <= 0) {
                  return 'Ingresa un precio mayor que cero.';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.save),
              label: Text(editing ? 'Guardar cambios' : 'Registrar producto'),
            ),
          ],
        ),
      ),
    );
  }
}
