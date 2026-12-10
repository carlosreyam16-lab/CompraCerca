class ApiProduct {
  const ApiProduct({
    required this.name,
    required this.description,
    required this.category,
    required this.price,
    required this.imageUrl,
  });

  final String name;
  final String description;
  final String category;
  final double price;
  final String imageUrl;

  factory ApiProduct.fromJson(Map<String, dynamic> json) => ApiProduct(
    name: json['title'] as String? ?? 'Producto sin nombre',
    description: json['description'] as String? ?? '',
    category: json['category'] as String? ?? 'Otros',
    price: (json['price'] as num? ?? 0).toDouble(),
    imageUrl: json['thumbnail'] as String? ?? '',
  );
}
