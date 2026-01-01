import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_ecommerce/domain/product/Entities/product_color_entity.dart';

class ProductEnttity {
  final String categoryId;
  final List<ProductColorEntity> colors;
  final Timestamp createdDate;
  final num discountedPrice;
  final int gender;
  final List<String> image;
  final num price;
  final List<String> sizes;
  final String productId;
  final int salesNumber;
  final String title;

  ProductEnttity({
    required this.categoryId,
    required this.colors,
    required this.createdDate,
    required this.discountedPrice,
    required this.gender,
    required this.image,
    required this.price,
    required this.sizes,
    required this.productId,
    required this.salesNumber,
    required this.title,
  });
}
