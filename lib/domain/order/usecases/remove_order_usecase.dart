import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce/core/usecase/usecase.dart';
import 'package:flutter_ecommerce/domain/order/repository/order_repo.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class RemoveOrderUsecase implements UseCase<Either, String> {
  @override
  Future<Either> call({String? params}) async {
    return sl<OrderRepository>().removeFromCart(params!);
  }
}
