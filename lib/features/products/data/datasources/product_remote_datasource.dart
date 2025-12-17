import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> fetchProducts({
    required int limit,
    required int skip,
  });
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final http.Client client;

  ProductRemoteDataSourceImpl(this.client);

  @override
  Future<List<ProductModel>> fetchProducts({
    required int limit,
    required int skip,
  }) async {
    final uri = Uri.parse(
      'https://dummyjson.com/products?limit=$limit&skip=$skip',
    );

    final response = await client.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to fetch products');
    }

    final decoded = json.decode(response.body) as Map<String, dynamic>;

    final List productsJson = decoded['products'];

    return productsJson
        .map((json) => ProductModel.fromJson(json))
        .toList();
  }
}
