import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:session_10/product.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, this.product});
  final Product? product;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  final CarouselSliderController controller = CarouselSliderController();
  int current = 0;

  @override
  Widget build(BuildContext context) {
    final p =
        widget.product ?? ModalRoute.of(context)!.settings.arguments as Product;

    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        title: const Center(
          child: Text(
            "Product Overview",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        backgroundColor: Colors.pink[50],
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ----------- SLIDER -------------
            CarouselSlider(
              carouselController: controller,
              options: CarouselOptions(
                height: 200,
                enlargeCenterPage: true,
                enableInfiniteScroll: false,
                autoPlay: true,
                onPageChanged: (index, reason) {
                  setState(() {
                    current = index;
                  });
                },
              ),
              items: p.imagePath.map((imgPath) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    imgPath,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                );
              }).toList(),
            ),

            /// ----------- DOTS -------------
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                p.imagePath.length,
                (index) => GestureDetector(
                  onTap: () => controller.animateToPage(index),
                  child: Container(
                    width: current == index ? 12 : 8,
                    height: current == index ? 12 : 8,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: current == index
                          ? Colors.redAccent
                          : Colors.grey[400],
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// ----------- TITLE & PRICE -------------
            Row(
              children: [
                Expanded(
                  child: Text(
                    p.title,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                Text(
                  "\$${p.price}",
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.red),
                ),
              ],
            ),

            const SizedBox(height: 4),

            /// ----------- STARS -------------
            Row(
              children: List.generate(5, (index) {
                return Icon(
                  index < p.stars ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                );
              }),
            ),

            const SizedBox(height: 8),

            /// ----------- DESCRIPTION -------------
            const Text(
              "Lorem ipsum is simply dummy text of the printing and typesetting industry.",
              softWrap: true,
            ),

            const Spacer(),

            /// ----------- BUTTONS -------------
            Row(
              children: [
                Container(
                  height: 60,
                  width: 60,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.shopping_cart,
                      color: Colors.red, size: 28),
                ),
                const SizedBox(width: 30),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Buy Now",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
