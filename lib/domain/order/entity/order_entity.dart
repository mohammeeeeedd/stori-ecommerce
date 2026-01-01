import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/domain/order/entity/cart_item_entity.dart';
import 'package:flutter_ecommerce/domain/order/entity/product_order_entity.dart';
import 'package:flutter_ecommerce/domain/order/entity/shipping_address_entity.dart';

class OrderEntity extends ChangeNotifier {
  final List<ProductOrderEntity>? products;
  final List<CartItemEntity> cartitem;
  ShippingAddressEntity? shippingAddress = ShippingAddressEntity();
  final String? createdDate;
  final int? itemcount;
  final double? totalprice;
  final String? code;
  final String? orderStatus;
  bool? payWithCash;

  OrderEntity({
    this.orderStatus,
    required this.cartitem,
    this.payWithCash,
    this.products,
    this.createdDate,
    this.itemcount,
    this.totalprice,
    this.code,
    this.shippingAddress,
  });

  void setPayment({required String method, required bool isPaid}) {
    this.payWithCash = isPaid;
    notifyListeners();
  }
}
