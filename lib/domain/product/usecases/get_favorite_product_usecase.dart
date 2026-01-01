import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce/core/usecase/usecase.dart';
import 'package:flutter_ecommerce/domain/product/Repository/product_repo.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class GetFavoriteProductUsecase implements UseCase<Either, dynamic> {
  @override
  Future<Either> call({params}) async {
    return await sl<ProductRepository>().getFavoriteProducts();
  }
}
