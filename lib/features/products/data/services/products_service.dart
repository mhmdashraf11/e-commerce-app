import 'package:dio/dio.dart';
import 'package:ecommerce_app_using_bloc/core/network/api_constants.dart';
import 'package:ecommerce_app_using_bloc/features/products/data/models/category_model.dart';
import 'package:ecommerce_app_using_bloc/features/products/data/models/product_model.dart';

import 'package:retrofit/retrofit.dart';

part 'products_service.g.dart';

@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class ProductsService {
  factory ProductsService(Dio dio, {String baseUrl}) = _ProductsService;
  @GET(ApiConstants.products)
  Future<ProductModel> getAllProducts({
    @Query("limit") int? limit,
    @Query("skip") int? skip,
  });
  @GET("products")
  Future<ProductModel> getProducts({
    @Query("limit") int? limit,
    @Query("skip") int? skip,
  });
  @GET("products/{id}")
  Future<Product> getProductById(@Path("id") int id);
  @GET("products/search")
  Future<List<Product>> searchProducts(@Query("q") String query);
  @GET("products/categories")
  Future<List<CategoryModel>> getCategories();
  @GET("products/category/{category}")
  Future<List<Product>> getProductsByCategory(
    @Path("category") String category,
    @Query("limit") int? limit,
  );
}
