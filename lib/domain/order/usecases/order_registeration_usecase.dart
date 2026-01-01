import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce/core/usecase/usecase.dart';
import 'package:flutter_ecommerce/data/order/models/order_registeration_req.dart';
import 'package:flutter_ecommerce/domain/order/repository/order_repo.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class OrderRegisterationUsecase
    implements UseCase<Either, OrderRegisterationReq> {
  @override
  Future<Either> call({OrderRegisterationReq? params}) async {
    return await sl<OrderRepository>().orderregisteration(params!);
  }
}
