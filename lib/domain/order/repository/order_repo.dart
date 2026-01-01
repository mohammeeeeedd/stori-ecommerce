import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce/data/order/models/add_to_cart_req.dart';
import 'package:flutter_ecommerce/data/order/models/order_registeration_req.dart';

abstract class OrderRepository {
  Future<Either> addToCart(AddToCartReq addToCartReq);

  Future<Either> getProductCart();

  Future<Either> removeFromCart(String id);

  Future<Either> orderregisteration(OrderRegisterationReq orders);

  Future<Either> getOrders();
}
