import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/domain/product/Entities/product_enttity.dart';

class ProductTitle extends StatelessWidget {
  final ProductEnttity productEnttity;
  const ProductTitle({super.key, required this.productEnttity});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: (16)),
      child: Text(
        productEnttity.title,
        maxLines: 1,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
