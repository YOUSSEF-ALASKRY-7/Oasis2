// lib/data/services/api_service.dart

import 'package:dio/dio.dart';

import '../models/product_model.dart';


class ApiService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://dummyjson.com',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));

  // ✅ Get all products (pagination)
  Future<Map<String, dynamic>> getProducts({int limit = 10, int skip = 0}) async {
    final res = await _dio.get('/products', queryParameters: {
      'limit': limit,
      'skip': skip,
    });
    return res.data;
  }

  // ✅ Get single product
  Future<ProductModel> getProductById(int id) async {
    final res = await _dio.get('/products/$id');
    return ProductModel.fromJson(res.data);
  }

  // ✅ Search
  Future<List<ProductModel>> searchProducts(String query) async {
    final res = await _dio.get('/products/search', queryParameters: {'q': query});
    return (res.data['products'] as List)
        .map((e) => ProductModel.fromJson(e))
        .toList();
  }

  // ✅ Get all categories
  Future<List<String>> getCategories() async {
    final res = await _dio.get('/products/category-list');
    return List<String>.from(res.data);
  }

  // ✅ Get products by category
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    final res = await _dio.get('/products/category/$category');
    return (res.data['products'] as List)
        .map((e) => ProductModel.fromJson(e))
        .toList();
  }

  // ✅ Sort products
  Future<List<ProductModel>> getSortedProducts({
    String sortBy = 'title',
    String order = 'asc',
  }) async {
    final res = await _dio.get('/products', queryParameters: {
      'sortBy': sortBy,
      'order': order,
    });
    return (res.data['products'] as List)
        .map((e) => ProductModel.fromJson(e))
        .toList();
  }
}