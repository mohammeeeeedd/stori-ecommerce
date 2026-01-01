import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/domain/product/Entities/product_enttity.dart';

class ProductPrice extends StatelessWidget {
  final ProductEnttity productEnttity;
  const ProductPrice({super.key, required this.productEnttity});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: (16)),
      child: Text(
        "\$${productEnttity.discountedPrice > 0 ? productEnttity.discountedPrice.toString() : productEnttity.price.toString()}",
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }
}
