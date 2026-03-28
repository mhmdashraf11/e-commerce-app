import 'package:ecommerce_app_using_bloc/core/constants/myColors.dart';
import 'package:ecommerce_app_using_bloc/features/products/data/models/category_model.dart';
import 'package:ecommerce_app_using_bloc/features/products/data/models/product_model.dart';
import 'package:ecommerce_app_using_bloc/features/products/presentation/cubit/products_cubit.dart';
import 'package:flutter/foundation.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final searchController = TextEditingController();
  @override
  void initState() {
    super.initState();
    // context.read<ProductsCubit>().getAllProducts(
    //   limit: 10,
    //   skip: 0,
    // ); // 👈 missing
    // context.read<ProductsCubit>().getCategories(); // 👈 missing
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Mycolors.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                buildSearchBar(searchController),
                const SizedBox(height: 20),
                textAndSeeAllRow(
                  'Categories',
                  onSeeAllTap: () {
                    // TODO: Navigate to categories screen
                  },
                ),
                const SizedBox(height: 20),
                SizedBox(height: 130, child: buildCategoriesList()),
                const SizedBox(height: 20),
                textAndSeeAllRow(
                  "New Arrival",
                  onSeeAllTap: () {
                    // TODO: Navigate to new arrival products screen
                  },
                ),
                const SizedBox(height: 20),
                buildProductsGrid(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget textAndSeeAllRow(String title, {required VoidCallback onSeeAllTap}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            fontFamily: GoogleFonts.inter().fontFamily,
          ),
        ),
        GestureDetector(
          onTap: () {
            onSeeAllTap();
          },
          child: Text(
            'See All',
            style: TextStyle(
              color: Mycolors.mintGreen,
              fontSize: 14,
              fontWeight: FontWeight.bold,
              fontFamily: GoogleFonts.inter().fontFamily,
            ),
          ),
        ),
      ],
    );
  }

  Widget buildSearchBar(TextEditingController controller) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: Colors.grey.shade400, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: 'what are you looking for?',
                hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () {
              // Handle tune icon tap
            },
            child: Icon(Icons.tune, color: Colors.grey.shade600, size: 20),
          ),
        ],
      ),
    );
  }

  Widget buildCategoriesList() {
    final List<CategoryModel> categories = [
      CategoryModel(
        name: 'Beauty',
        slug: '',
        url: '',
        thumbnail:
            'https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=200',
      ),
      CategoryModel(
        name: 'Laptops',
        slug: '',
        url: '',
        thumbnail:
            'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=200',
      ),
      CategoryModel(
        name: 'Womens Bags',
        slug: '',
        url: '',
        thumbnail:
            'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=200',
      ),
      CategoryModel(
        name: 'Womens Dresses',
        slug: '',
        url: '',
        thumbnail:
            'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=200',
      ),
      CategoryModel(
        name: 'Womens Jewellery',
        slug: '',
        url: '',
        thumbnail:
            'https://images.unsplash.com/photo-1515562141207-7a88fb7ce338?w=200',
      ),
      CategoryModel(
        name: 'Womens Shoes',
        slug: '',
        url: '',
        thumbnail:
            'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=200',
      ),
      CategoryModel(
        name: 'Womens Watches',
        slug: '',
        url: '',
        thumbnail:
            'https://images.unsplash.com/photo-1548169874-53e85f753f1e?w=200',
      ),
      CategoryModel(
        name: 'Mens Shirts',
        slug: '',
        url: '',
        thumbnail:
            'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=200',
      ),
      CategoryModel(
        name: 'Mens Shoes',
        slug: '',
        url: '',
        thumbnail:
            'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=200',
      ),
      CategoryModel(
        name: 'Mens Watches',
        slug: '',
        url: '',
        thumbnail:
            'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=200',
      ),
    ];

    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: categories.length,
      itemBuilder: (context, index) {
        return Container(
          width: 200,
          margin: const EdgeInsets.symmetric(horizontal: 8),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade300),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade200,
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  categories[index].name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              CircleAvatar(
                radius: 40,
                backgroundImage: NetworkImage(
                  categories[index].thumbnail ?? '',
                ),
                onBackgroundImageError: (_, __) {},
                backgroundColor: Colors.grey.shade200,
              ),
              const SizedBox(width: 4),
            ],
          ),
        );
      },
    );
  }

  Widget buildProductsGrid() {
    return BlocBuilder<ProductsCubit, ProductsState>(
      buildWhen: (previous, current) {
        return current is ProductsLoading ||
            current is ProductsLoaded ||
            current is ProductsPaginating ||
            current is ProductsError;
      },
      builder: (context, state) {
        if (state is ProductsLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is ProductsError) {
          return Center(
            child: Text(
              state.error.message.isNotEmpty
                  ? state.error.message
                  : 'Something went wrong',
              style: const TextStyle(color: Colors.red, fontSize: 16),
            ),
          );
        }

        final products = state is ProductsLoaded
            ? state.products
            : state is ProductsPaginating
            ? state.products
            : <Product>[];
        products.shuffle();
        if (products.isEmpty) {
          return const Center(child: Text('No products available'));
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.7,
          ),
          itemBuilder: (context, index) {
            final product = products[index];
            return productCard(product);
          },
        );
      },
    );
  }

  Widget productCard(Product product) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade300),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade200,
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                    image: DecorationImage(
                      image: NetworkImage(product.thumbnail),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Text(
                  product.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Text(
                  '\$${product.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    // color: Mycolors.mintGreen,
                  ),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 15,
          right: 9,
          child: const Icon(
            Icons.favorite_border,
            color: Colors.grey,
            size: 27,
          ),
        ),
      ],
    );
  }
}
