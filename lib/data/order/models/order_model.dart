import 'package:flutter_ecommerce/data/order/models/product_order_model.dart';
import 'package:flutter_ecommerce/data/order/models/shipping_address_model.dart';
import 'package:flutter_ecommerce/domain/order/entity/cart_item_entity.dart';
import 'package:flutter_ecommerce/domain/order/entity/order_entity.dart';

class OrderModel {
  final List<ProductOrderModel> products;
  final List<CartItemEntity> cartitem;
  final ShippingAddressModel shippingAddress;
  final String createdDate;
  final int itemcount;
  final double totalprice;
  final String code;
  final String paymentMethod;
  final String? orderStatus;

  OrderModel({
    required this.orderStatus,
    required this.cartitem,
    required this.paymentMethod,
    required this.products,
    required this.shippingAddress,
    required this.createdDate,
    required this.itemcount,
    required this.totalprice,
    required this.code,
  });

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      orderStatus: map['orderStatus']?.toString() ?? "",
      cartitem:
          (map['cartitem'] as List<dynamic>? ?? [])
              .map(
                (e) =>
                    e is Map<String, dynamic>
                        ? CartItemEntity.fromMap(e)
                        : null,
              )
              .whereType<CartItemEntity>()
              .toList(),
      paymentMethod: map['paymentmethod']?.toString() ?? "",
      products:
          (map['products'] as List<dynamic>? ?? [])
              .map(
                (e) =>
                    e is Map<String, dynamic>
                        ? ProductOrderModel.fromMap(e)
                        : null,
              )
              .whereType<ProductOrderModel>()
              .toList(),
      shippingAddress:
          map['shippingAddress'] is Map<String, dynamic>
              ? ShippingAddressModel.fromMap(map['shippingAddress'])
              : ShippingAddressModel(),
      createdDate: map['createdDate']?.toString() ?? "",
      itemcount: (map['itemcount'] as num?)?.toInt() ?? 0,
      totalprice: (map['totalprice'] as num?)?.toDouble() ?? 0.0,
      code: map['code']?.toString() ?? "",
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'paymentMethod': paymentMethod,
      'products': products.map((e) => e.toMap()).toList(),
      'shippingAddress': shippingAddress.toMap(),
      'createdDate': createdDate,
      'itemcount': itemcount,
      'totalprice': totalprice,
      'code': code,
    };
  }
}

extension OrderModelX on OrderModel {
  OrderEntity toEntity() {
    return OrderEntity(
      cartitem: cartitem,
      payWithCash: paymentMethod == "cash on delivery" ? true : false,
      products: products.map((e) => e.toEntity()).toList(),
      createdDate: createdDate,
      itemcount: itemcount,
      totalprice: totalprice,
      code: code,
      orderStatus: orderStatus,
      shippingAddress: shippingAddress?.toEntity(),
    );
  }
}
