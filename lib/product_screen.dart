import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:session_10/app_routs.dart';
import 'package:session_10/cart.dart';
import 'package:session_10/custom_chip.dart';
import 'package:session_10/custom_product_card.dart';
import 'package:session_10/favorits.dart';
import 'package:session_10/product.dart';
import 'package:session_10/profile.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  final List<Product> products = [
    Product(title: "T-Shirt", price: "300", stars: 4, quantity: 55, imagePath: [
      "assets/images/image1.jpg",
      "assets/images/image1.jpg",
      "assets/images/image1.jpg",
    ]),
    Product(title: "Jacket", price: "500", stars: 5, quantity: 666, imagePath: [
      "assets/images/image2.jpg",
      "assets/images/image2.jpg",
      "assets/images/image2.jpg",
    ]),
    Product(
        title: "Child Jacket",
        price: "800",
        stars: 3,
        quantity: 323,
        imagePath: [
          "assets/images/image3.jpg",
          "assets/images/image3.jpg",
          "assets/images/image3.jpg",
        ]),
    Product(title: "Hooded", price: "700", stars: 2, quantity: 88, imagePath: [
      "assets/images/image4.jpg",
      "assets/images/image4.jpg",
      "assets/images/image4.jpg",
    ]),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF1F4),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.search,
                              color: Colors.redAccent,
                            ),
                            SizedBox(
                              width: 8,
                            ),
                            Text(
                              'Find Your Product',
                              style: TextStyle(
                                  color: Colors.redAccent, fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.notifications,
                        color: Colors.redAccent,
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
                //  Image.asset('assets/images/freed.jpeg'),
                const SizedBox(
                  height: 15,
                ),

                Container(
                  height: 100,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.yellow, // لون الخلفية
                    borderRadius: BorderRadius.circular(12), // الحواف الدائرية
                  ),
                  clipBehavior: Clip.hardEdge, // علشان الصورة تاخد نفس الحواف
                  child: Image.asset(
                    'assets/images/freed.jpeg',
                    fit: BoxFit.cover, // علشان تملى الكونتينر
                  ),
                ),
                const SizedBox(height: 15),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    SizedBox(
                      width: 5,
                    ),
                    CustomChipWidget(text: 'All'),
                    CustomChipWidget(text: 'Category'),
                    CustomChipWidget(text: 'Top'),
                    CustomChipWidget(text: 'Recomended'),
                    SizedBox(
                      width: 5,
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                SizedBox(
                  height: 210,
                  child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.productDetails,
                              arguments: products[index],
                            );
                          },
                          child: CustomProductCard(
                              title: products[index].title,
                              price: products[index].price,
                              stars: products[index].stars,
                              quantity: products[index].quantity,
                              imagePath: products[index].imagePath[0]),
                        );
                      }),
                ),

                const SizedBox(height: 16),
                const Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    "Newest Products",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),

                GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 0.75),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.productDetails,
                            arguments: products[index],
                          );
                        },
                        child: CustomProductCard(
                            title: products[index].title,
                            price: products[index].price,
                            stars: products[index].stars,
                            quantity: products[index].quantity,
                            imagePath: products[index].imagePath[0]),
                      );
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
