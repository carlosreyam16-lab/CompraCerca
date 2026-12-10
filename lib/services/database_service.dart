import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../models/product.dart';

class DatabaseService {
  DatabaseService._();
  static final DatabaseService instance = DatabaseService._();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    final folder = await getDatabasesPath();
    _db = await openDatabase(
      p.join(folder, 'compra_cerca.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE products (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            description TEXT NOT NULL,
            category TEXT NOT NULL,
            price REAL NOT NULL,
            imageUrl TEXT NOT NULL DEFAULT '',
            isFavorite INTEGER NOT NULL DEFAULT 0
          )
        ''');
      },
    );
    return _db!;
  }

  Future<void> seedIfEmpty() async {
    final db = await database;
    final rows = await db.rawQuery('SELECT COUNT(*) AS total FROM products');
    if ((Sqflite.firstIntValue(rows) ?? 0) > 0) return;

    final examples = [
      const Product(name: 'Polera urbana',
          description: 'Polera cómoda para uso diario.',
          category: 'Ropa', price: 39.90),
      const Product(name: 'Audífonos Bluetooth',
          description: 'Audífonos inalámbricos.',
          category: 'Electrónica', price: 59.90),
      const Product(name: 'Lámpara de mesa',
          description: 'Iluminación para el hogar.',
          category: 'Hogar', price: 45.00),
      const Product(name: 'Zapatillas deportivas',
          description: 'Calzado para actividades diarias.',
          category: 'Deportes', price: 89.90),
    ];

    final batch = db.batch();
    for (final item in examples) {
      final values = item.toMap()..remove('id');
      batch.insert('products', values);
    }
    await batch.commit(noResult: true);
  }

  Future<List<Product>> getProducts({String? search}) async {
    final db = await database;
    final query = search?.trim() ?? '';
    final rows = await db.query(
      'products',
      where: query.isEmpty ? null : 'name LIKE ? OR category LIKE ?',
      whereArgs: query.isEmpty ? null : ['%$query%', '%$query%'],
      orderBy: 'id DESC',
    );
    return rows.map(Product.fromMap).toList();
  }

  Future<List<Product>> getFavorites() async {
    final db = await database;
    final rows = await db.query(
      'products',
      where: 'isFavorite = ?',
      whereArgs: [1],
      orderBy: 'name COLLATE NOCASE',
    );
    return rows.map(Product.fromMap).toList();
  }

  Future<int> insertProduct(Product product) async {
    final db = await database;
    final values = product.toMap()..remove('id');
    return db.insert('products', values);
  }

  Future<int> updateProduct(Product product) async {
    if (product.id == null) {
      throw ArgumentError('El producto no tiene identificador.');
    }
    final db = await database;
    final values = product.toMap()..remove('id');
    return db.update(
      'products', values, where: 'id = ?', whereArgs: [product.id],
    );
  }

  Future<int> deleteProduct(int id) async {
    final db = await database;
    return db.delete('products', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> setFavorite(Product product, bool value) async {
    if (product.id == null) return;
    final db = await database;
    await db.update(
      'products',
      {'isFavorite': value ? 1 : 0},
      where: 'id = ?',
      whereArgs: [product.id],
    );
  }

  Future<Map<String, int>> getSummary() async {
    final db = await database;
    final total = await db.rawQuery(
      'SELECT COUNT(*) AS total FROM products',
    );
    final favorites = await db.rawQuery(
      'SELECT COUNT(*) AS total FROM products WHERE isFavorite = 1',
    );
    return {
      'products': Sqflite.firstIntValue(total) ?? 0,
      'favorites': Sqflite.firstIntValue(favorites) ?? 0,
    };
  }
}
