import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:ecommerce_app_using_bloc/core/network/api_constants.dart';
import 'package:ecommerce_app_using_bloc/core/network/api_error_model.dart';
import 'package:ecommerce_app_using_bloc/features/products/data/models/category_model.dart';
import 'package:ecommerce_app_using_bloc/features/products/data/models/product_model.dart';
import 'package:ecommerce_app_using_bloc/features/products/data/repositories/products_repository.dart';
import 'package:ecommerce_app_using_bloc/features/products/data/services/products_service.dart';
import 'package:meta/meta.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final ProductsRepository productsRepository;
  ProductsCubit(this.productsRepository) : super(ProductsInitial());
  Future<void> getAllProducts({int? limit, int? skip}) async {
    emit(ProductsLoading());
    final result = await productsRepository.getAllProducts(
      limit: limit,
      skip: skip,
    );
    // print(result);
    result.when(
      onSuccess: (products) => emit(ProductsLoaded(products.products)),
      onError: (error) =>
          emit(ProductsError(ApiErrorModel(message: error.message))),
    );
  }

  Future<void> getProductById(int id) async {
    emit(ProductsLoading());
    final result = await productsRepository.getProductById(id);
    result.when(
      onSuccess: (product) => emit(ProductsLoaded([product])),
      onError: (error) =>
          emit(ProductsError(ApiErrorModel(message: error.message))),
    );
  }

  Future<void> searchProducts(String query) async {
    emit(ProductsLoading());
    final result = await productsRepository.searchProducts(query);
    result.when(
      onSuccess: (products) => emit(ProductsLoaded(products)),
      onError: (error) =>
          emit(ProductsError(ApiErrorModel(message: error.message))),
    );
  }

  // Future<void> getCategories() async {
  //   emit(CategoriesLoading());
  //   final result = await productsRepository.getCategories();
  //   result.when(
  //     onSuccess: (categories) => emit(CategoriesLoaded(categories)),
  //     onError: (error) =>
  //         emit(CategoriesError(ApiErrorModel(message: error.message))),
  //   );
  // }
  Future<void> getCategories() async {
    emit(CategoriesLoading());
    final result = await productsRepository.getCategories();
    result.when(
      onSuccess: (categories) async {
        // Fetch one product per category to get its thumbnail
        final enriched = await Future.wait(
          categories.map((category) async {
            final productResult = await productsRepository
                .getProductsByCategory(category.slug, 1);
            productResult.when(
              onSuccess: (products) {
                if (products.isNotEmpty) {
                  category.thumbnail = products.first.thumbnail;
                }
              },
              onError: (_) {},
            );
            return category;
          }),
        );
        emit(CategoriesLoaded(enriched));
      },
      onError: (error) {
        print('Error fetching categories: ${error.message}');
        emit(CategoriesError(ApiErrorModel(message: error.message)));
      },
    );
  }

  Future<void> getProductsByCategory(String category, int? limit) async {
    emit(ProductsLoading());
    final result = await productsRepository.getProductsByCategory(
      category,
      limit,
    );
    result.when(
      onSuccess: (products) => emit(ProductsLoaded(products)),
      onError: (error) =>
          emit(ProductsError(ApiErrorModel(message: error.message))),
    );
  }
}
