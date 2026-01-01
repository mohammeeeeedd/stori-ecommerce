import 'package:flutter_ecommerce/domain/order/entity/cart_item_entity.dart';

class CartEntity {
  final List<CartItemEntity> items;
  final double totalPrice; // مجموع أسعار كل العناصر
  final int itemCount; // مجموع الكميات
  final String createdDate; // تاريخ انشاء الكارت (اختياري)

  CartEntity({
    required this.items,
    required this.totalPrice,
    required this.itemCount,
    required this.createdDate,
  });
  double calculateTotalPrice() {
    double totalPrice = 0;
    for (var carItem in items) {
      totalPrice += carItem.totalprice;
    }
    return totalPrice;
  }
}
