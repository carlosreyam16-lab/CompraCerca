class Product {
  const Product({
    this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.price,
    this.imageUrl = '',
    this.isFavorite = false,
  });

  final int? id;
  final String name;
  final String description;
  final String category;
  final double price;
  final String imageUrl;
  final bool isFavorite;

  Map<String, Object?> toMap() => {
    'id': id,
    'name': name,
    'description': description,
    'category': category,
    'price': price,
    'imageUrl': imageUrl,
    'isFavorite': isFavorite ? 1 : 0,
  };

  factory Product.fromMap(Map<String, Object?> map) => Product(
    id: map['id'] as int?,
    name: map['name'] as String,
    description: map['description'] as String? ?? '',
    category: map['category'] as String? ?? 'Otros',
    price: (map['price'] as num).toDouble(),
    imageUrl: map['imageUrl'] as String? ?? '',
    isFavorite: (map['isFavorite'] as int? ?? 0) == 1,
  );
}
