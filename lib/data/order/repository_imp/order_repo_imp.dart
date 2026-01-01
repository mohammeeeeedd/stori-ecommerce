import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce/data/order/datasources/order_firebase_service.dart';
import 'package:flutter_ecommerce/data/order/models/add_to_cart_req.dart';
import 'package:flutter_ecommerce/data/order/models/order_model.dart';
import 'package:flutter_ecommerce/data/order/models/order_registeration_req.dart';
import 'package:flutter_ecommerce/data/order/models/product_order_model.dart';
import 'package:flutter_ecommerce/domain/order/repository/order_repo.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class OrderRepoImp extends OrderRepository {
  @override
  Future<Either> addToCart(AddToCartReq addToCartReq) async {
    return sl<OrderFirebaseService>().addToCart(addToCartReq);
  }

  @override
  Future<Either> getProductCart() async {
    var returneddata = await sl<OrderFirebaseService>().getProductCart();

    return returneddata.fold(
      (error) => Left(error),
      (data) => Right(
        List.from(
          data,
        ).map((e) => ProductOrderModel.fromMap(e).toEntity()).toList(),
      ),
    );
  }

  @override
  Future<Either> removeFromCart(String id) async {
    var returneddata = await sl<OrderFirebaseService>().removeFromCart(id);
    return returneddata.fold(
      (error) => Left(error),
      (message) => Right(message),
    );
  }

  @override
  Future<Either> orderregisteration(OrderRegisterationReq orders) async {
    var returneddata = await sl<OrderFirebaseService>().orderregisteration(
      orders,
    );
    return returneddata.fold(
      (error) => Left(error),
      (message) => Right(message),
    );
  }

  @override
  Future<Either> getOrders() async {
    var returnedData = await sl<OrderFirebaseService>().getOrders();
    return returnedData.fold(
      (error) {
        return Left(error);
      },
      (data) {
        return Right(
          List.from(data).map((e) => OrderModel.fromMap(e).toEntity()).toList(),
        );
      },
    );
  }
}
