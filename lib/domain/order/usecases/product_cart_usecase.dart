import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce/core/usecase/usecase.dart';
import 'package:flutter_ecommerce/domain/order/repository/order_repo.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class GetProductCartUsecase implements UseCase<Either, dynamic> {
  @override
  Future<Either> call({dynamic params}) async {
    return await sl<OrderRepository>().getProductCart();
  }
}
