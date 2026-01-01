import 'package:flutter_ecommerce/domain/order/entity/product_order_entity.dart';

class CartItemEntity {
  final String productId;
  final String productImage;
  final String productTitle;
  final double productPrice;
  final String productSize;
  final String productColor;
  final int productQuantity; // الكمية
  final double totalprice; // productPrice * productQuantity
  final String createdDate;
  final String id; // ID للعنصر داخل الكارت

  CartItemEntity({
    required this.id,
    required this.productId,
    required this.productImage,
    required this.productTitle,
    required this.productPrice,
    required this.productSize,
    required this.productColor,
    required this.productQuantity,
    required this.totalprice,
    required this.createdDate,
  });
  factory CartItemEntity.fromMap(Map<String, dynamic> map) {
    return CartItemEntity(
      id: map['id'],
      productId: map['productId'],
      productImage: map['productImage'],
      productTitle: map['productTitle'],
      productPrice: map['productPrice'],
      productSize: map['productSize'],
      productColor: map['productColor'],
      productQuantity: map['productQuantity'],
      totalprice: map['totalprice'],
      createdDate: map['createdDate'],
    );
  }
}

extension CartItemToProductOrder on CartItemEntity {
  ProductOrderEntity toProductOrderEntity() {
    return ProductOrderEntity(
      id: id,
      productId: productId,
      productImage: productImage,
      productTitle: productTitle,
      productPrice: productPrice,
      productSize: productSize,
      productColor: productColor,
      productQuantity: productQuantity,
      totalprice: totalprice,
      createdDate: createdDate,
    );
  }
}
