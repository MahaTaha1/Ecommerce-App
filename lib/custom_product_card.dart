import 'package:flutter/material.dart';

class CustomProductCard extends StatefulWidget {
  CustomProductCard(
      {super.key,
      required this.title,
      required this.price,
      required this.stars,
      required this.quantity,
      required this.imagePath});

  final String title;
  final String price;
  final int stars;
  final int quantity;
  final String imagePath;

  @override
  State<CustomProductCard> createState() => _CustomProductCardState();
}

class _CustomProductCardState extends State<CustomProductCard> {
  bool pressed = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      margin: EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  widget.imagePath,
                  height: 140,
                  width: 140,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 5,
                right: 5,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        pressed = !pressed;
                      });
                    },
                    child: Icon(
                      pressed ? Icons.favorite : Icons.favorite_border,
                      color: Colors.redAccent,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(widget.title,
              style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          Row(
            // mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 16),
              const SizedBox(width: 4),
              Text("(${widget.quantity})"),
              const SizedBox(width: 4),
              Text("\$${widget.price}",
                  style: const TextStyle(color: Colors.redAccent)),
            ],
          ),
        ],
      ),
    );
  }
}
