import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final String text;
  final double price;
  final String imageUrl;
  final Color backGroundColor;

  const ProductCard({
    super.key,
    required this.text,
    required this.imageUrl,
    required this.price,
    required this.backGroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: backGroundColor, borderRadius: BorderRadius.circular(20)),
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(text, style: Theme.of(context).textTheme.titleMedium),
          SizedBox(height: 10),
          Text('\$$price', style: Theme.of(context).textTheme.titleSmall),
          SizedBox(height: 10),
          Center(child: Image.asset(imageUrl, height: 175)),
        ],
      ),
    );
  }
}
