part of 'products_cubit.dart';

@immutable
abstract class ProductsState {}

class ProductsInitial extends ProductsState {}

class ProductsLoading extends ProductsState {}

class ProductsPaginating extends ProductsState {
  final List<Product> products;
  ProductsPaginating({required this.products});
}

class ProductsLoaded extends ProductsState {
  final List<Product> products;

  ProductsLoaded(this.products);
}

class ProductsError extends ProductsState {
  final ApiErrorModel error;

  ProductsError(this.error);
}

// class ProductDetailsLoaded extends ProductsState {
//   final Product product;

//   ProductDetailsLoaded(this.product);
// }
class CategoriesLoading extends ProductsState {}

class CategoriesLoaded extends ProductsState {
  final List<CategoryModel> categories;

  CategoriesLoaded(this.categories);
}

class CategoriesError extends ProductsState {
  final ApiErrorModel error;

  CategoriesError(this.error);
}
