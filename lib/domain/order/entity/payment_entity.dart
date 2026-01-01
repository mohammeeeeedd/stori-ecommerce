import 'package:flutter_ecommerce/domain/order/entity/cart_entity.dart';
import 'package:flutter_ecommerce/domain/order/entity/shipping_address_entity.dart';

class PaymentEntity {
  final CartEntity cart;
  final ShippingAddressEntity shippingAddress;
  final String paymentMethod; // "paypal" or "stripe"

  PaymentEntity({
    required this.cart,
    required this.shippingAddress,
    required this.paymentMethod,
  });
}
