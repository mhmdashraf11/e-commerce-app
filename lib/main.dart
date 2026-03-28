import 'package:dio/dio.dart';
import 'package:ecommerce_app_using_bloc/config/router/app_router.dart';
import 'package:ecommerce_app_using_bloc/config/router/routes.dart';
import 'package:ecommerce_app_using_bloc/features/products/data/repositories/products_repository.dart';
import 'package:ecommerce_app_using_bloc/features/products/data/services/products_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Future<void> main() async {
  // final products = ProductsService(Dio());
  // final product = await products.getProducts();
  // final product = await ProductsRepository
  // print(product.products[0].title);
  // print(product as dynamic);
  runApp(MyApp(appRouter: AppRouter()));
}

class MyApp extends StatelessWidget {
  final AppRouter appRouter;
  const MyApp({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: GoogleFonts.inter().fontFamily),
      initialRoute: Routes.home,
      onGenerateRoute: appRouter.onGenerateRoute,
    );
  }
}
