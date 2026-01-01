import 'package:flutter_ecommerce/data/order/models/order_status.dart';
import 'package:flutter_ecommerce/data/order/models/product_order_model.dart';
import 'package:flutter_ecommerce/data/order/models/shipping_address_model.dart';
import 'package:flutter_ecommerce/domain/order/entity/product_order_entity.dart';

class OrderRegisterationReq {
  final List<ProductOrderEntity> products;
  final ShippingAddressModel shippingAddress;
  final String createdDate;
  final int itemcount;
  final double totalprice;
  final String code;
  final String paymentmethod;

  OrderRegisterationReq({
    required this.code,
    required this.products,
    required this.shippingAddress,
    required this.createdDate,
    required this.itemcount,
    required this.totalprice,

    required this.paymentmethod,
    List<OrderStatusModel>? orderStatus,
  });

  Map<String, dynamic> toMap() {
    return {
      'code': code,
      'products':
          products
              .map((e) => ProductOrderModel.fromEntity(entity: e).toMap())
              .toList(),
      'shippingAddress': shippingAddress.toMap(),
      'createdDate': createdDate,
      'itemcount': itemcount,
      'totalprice': totalprice,
      'paymentmethod': paymentmethod,

      'orderStatus': 'pending',
    };
  }
}
