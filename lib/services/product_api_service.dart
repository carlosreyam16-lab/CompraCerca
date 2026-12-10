import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/api_product.dart';

class ProductApiService {
  static final Uri endpoint =
      Uri.parse('https://dummyjson.com/products?limit=30');

  Future<List<ApiProduct>> fetchProducts() async {
    final response = await http
        .get(endpoint, headers: {'Accept': 'application/json'})
        .timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception('Error del servidor: ${response.statusCode}');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final items = data['products'] as List<dynamic>? ?? [];
    return items
        .map((item) => ApiProduct.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
