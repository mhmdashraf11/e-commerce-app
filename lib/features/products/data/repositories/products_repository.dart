import 'package:ecommerce_app_using_bloc/core/network/api_result.dart';
import 'package:ecommerce_app_using_bloc/features/products/data/models/category_model.dart';
import 'package:ecommerce_app_using_bloc/features/products/data/models/product_model.dart';
import 'package:ecommerce_app_using_bloc/features/products/data/services/products_service.dart';

class ProductsRepository {
  final ProductsService productsService;

  ProductsRepository({required this.productsService});
  Future<ApiResult<ProductModel>> getAllProducts({
    int? limit,
    int? skip,
  }) async {
    try {
      final response = await productsService.getAllProducts(
        limit: limit,
        skip: skip,
      );
      // print(response);
      // final products = response;
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.error(e.toString());
    }
  }

  Future<ApiResult<Product>> getProductById(int id) async {
    try {
      final response = await productsService.getProductById(id);
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.error(e.toString());
    }
  }

  Future<ApiResult<List<Product>>> searchProducts(String query) async {
    try {
      final response = await productsService.searchProducts(query);
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.error(e.toString());
    }
  }

  Future<ApiResult<List<CategoryModel>>> getCategories() async {
    try {
      final response = await productsService.getCategories();
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.error(e.toString());
    }
  }

  Future<ApiResult<List<Product>>> getProductsByCategory(
    String category,
    int? limit,
  ) async {
    try {
      final response = await productsService.getProductsByCategory(
        category,
        limit,
      );
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.error(e.toString());
    }
  }
}
