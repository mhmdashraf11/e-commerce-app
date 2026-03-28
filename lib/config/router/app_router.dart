import 'package:dio/dio.dart';
import 'package:ecommerce_app_using_bloc/config/router/routes.dart';
import 'package:ecommerce_app_using_bloc/features/products/data/models/product_model.dart';
import 'package:ecommerce_app_using_bloc/features/products/data/repositories/products_repository.dart';
import 'package:ecommerce_app_using_bloc/features/products/data/services/products_service.dart';
import 'package:ecommerce_app_using_bloc/features/products/presentation/cubit/products_cubit.dart';
import 'package:ecommerce_app_using_bloc/features/products/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouter {
  late final ProductsRepository productsRepository;
  late final ProductsCubit productsCubit;
  AppRouter() {
    productsRepository = ProductsRepository(
      productsService: ProductsService(Dio()),
    );
    productsCubit = ProductsCubit(productsRepository);
  }

  Route? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.home:
        return MaterialPageRoute(
          //50
          builder: (_) => BlocProvider(
            create: (context) => productsCubit
              ..getAllProducts(limit: 30, skip: 75)
              ..getCategories(),
            child: HomeScreen(),
          ),
        );
      default:
        return null;
    }
  }
}
