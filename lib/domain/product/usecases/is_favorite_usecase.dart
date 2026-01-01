import 'package:flutter_ecommerce/core/usecase/usecase.dart';
import 'package:flutter_ecommerce/domain/product/Repository/product_repo.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class IsFavoriteUsecase implements UseCase<bool, String> {
  @override
  Future<bool> call({String? params}) async {
    return await sl<ProductRepository>().isFavorite(params!);
  }
}
