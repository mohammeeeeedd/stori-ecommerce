import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce/core/usecase/usecase.dart';
import 'package:flutter_ecommerce/data/order/models/add_to_cart_req.dart';
import 'package:flutter_ecommerce/domain/order/repository/order_repo.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class AddToCartUsecase implements UseCase<Either, AddToCartReq> {
  @override
  Future<Either> call({AddToCartReq? params}) async {
    return await sl<OrderRepository>().addToCart(params!);
  }
}
