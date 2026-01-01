import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce/core/usecase/usecase.dart';
import 'package:flutter_ecommerce/domain/product/Entities/product_enttity.dart';
import 'package:flutter_ecommerce/domain/product/Repository/product_repo.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class AddOrRemoveFavorireUsecase implements UseCase<Either, ProductEnttity> {
  @override
  Future<Either> call({ProductEnttity? params}) async {
    return await sl<ProductRepository>().addOrRemoveFavoriteProduct(params!);
  }
}
