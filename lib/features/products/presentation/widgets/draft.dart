import 'package:ecommerce_app_using_bloc/core/constants/myColors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Widget PromoCard() {
  return Container(
    height: 170,
    decoration: BoxDecoration(
      color: Mycolors.mintGreen,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.shade300,
          blurRadius: 6,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Row(
      children: [
        Expanded(
          child: Padding(
            // padding: const EdgeInsets.all(8.0),
            // padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            padding: const EdgeInsets.only(left: 16, top: 20, bottom: 20),
            // padding: const
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  // width: 100,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(
                    'Limited Offer!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      fontFamily: GoogleFonts.inter().fontFamily,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'First Purchase Enjoy a Special Offer',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    fontFamily: GoogleFonts.inter().fontFamily,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  // height: 10,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      Text(
                        'Shop Now',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          fontFamily: GoogleFonts.inter().fontFamily,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.black,

                          size: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        // SizedBox(width: 6),
        Image.asset(
          'assets/images/image2.png',
          height: 170,
          width: 170,

          // width: double.infinity,
          // fit: BoxFit.cover,
        ),
      ],
    ),
  );
}

const List<String> categories = [
  'Beauty',
  'Fragrances',
  'Furniture',
  'Groceries',
  'Home Decoration',
  'Kitchen Accessories',
  'Laptops',
  'Mens Shirts',
  'Mens Shoes',
  'Mens Watches',
  'Mobile Accessories',
  'Motorcycle',
  'Skin Care',
  'Smartphones',
  'Sports Accessories',
  'Sunglasses',
  'Tablets',
  'Tops',
  'Vehicle',
  'Womens Bags',
  'Womens Dresses',
  'Womens Jewellery',
  'Womens Shoes',
  'Womens Watches',
];
