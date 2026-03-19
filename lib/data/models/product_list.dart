// lib/modules/products/product_list/product_list_controller.dart

import 'package:get/get.dart';
import 'package:oisis2/data/models/product_model.dart';

import '../serv/api_service.dart';


class ProductListController extends GetxController {
  final ApiService _api = ApiService();

  final products = <ProductModel>[].obs;
  final categories = <String>[].obs;
  final isLoading = false.obs;
  final selectedCategory = ''.obs;
  final searchQuery = ''.obs;

  int _skip = 0;
  final int _limit = 10;
  final hasMore = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
    fetchCategories();
  }

  // تحميل المنتجات مع pagination
  Future<void> fetchProducts({bool reset = false}) async {
    if (reset) {
      _skip = 0;
      products.clear();
      hasMore.value = true;
    }

    if (!hasMore.value) return;
    isLoading.value = true;

    try {
      final data = await _api.getProducts(limit: _limit, skip: _skip);
      final List newProducts = data['products'];
      products.addAll(newProducts.map((e) => ProductModel.fromJson(e)));
      _skip += _limit;
      if (products.length >= data['total']) hasMore.value = false;
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchCategories() async {
    categories.value = await _api.getCategories();
  }

  Future<void> filterByCategory(String category) async {
    selectedCategory.value = category;
    isLoading.value = true;
    products.value = await _api.getProductsByCategory(category);
    isLoading.value = false;
  }

  Future<void> search(String query) async {
    if (query.isEmpty) return fetchProducts(reset: true);
    isLoading.value = true;
    products.value = await _api.searchProducts(query);
    isLoading.value = false;
  }
}