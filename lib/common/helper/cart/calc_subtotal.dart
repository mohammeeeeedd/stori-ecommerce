import 'package:flutter_ecommerce/domain/order/entity/product_order_entity.dart';

class Carthelper {
  static double calculatesubtotal(List<ProductOrderEntity> products) {
    double subtotal = 0;
    for (var item in products) {
      subtotal = subtotal + item.totalprice;
    }
    return subtotal;
  }
}
