import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce/core/usecase/usecase.dart';
import 'package:flutter_ecommerce/domain/product/Repository/product_repo.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class SearchProductUsecase implements UseCase<Either, String> {
  @override
  Future<Either> call({String? params}) async {
    if (params == null || params.trim().isEmpty) {
      return const Right([]); // ترجع list فاضية بدل ما تعمل crash
    }
    return await sl<ProductRepository>().getProductByTitle(params);
  }
}
