import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce/data/product/datasources/product_data_service.dart';
import 'package:flutter_ecommerce/data/product/models/product_model.dart';
import 'package:flutter_ecommerce/domain/product/Entities/product_enttity.dart';
import 'package:flutter_ecommerce/domain/product/Repository/product_repo.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class ProductRepositoryImp extends ProductRepository {
  @override
  Future<Either> getTopSelling() async {
    var returnedData = await sl<ProductDataService>().getTopSelling();
    return returnedData.fold(
      (error) {
        return Left(error);
      },
      (data) {
        return Right(
          List.from(
            data,
          ).map((e) => ProductModel.fromMap(e).toEntity()).toList(),
        );
      },
    );
  }

  @override
  Future<Either> getNewIn() async {
    var newin = await sl<ProductDataService>().getNewIn();
    return newin.fold(
      (error) {
        return Left(error);
      },
      (data) {
        return Right(
          List.from(
            data,
          ).map((e) => ProductModel.fromMap(e).toEntity()).toList(),
        );
      },
    );
  }

  @override
  Future<Either> getProductByCategoryId(String categoryId) async {
    var returnedData = await sl<ProductDataService>().getProductByCategoryId(
      categoryId,
    );
    return returnedData.fold(
      (error) {
        return Left(error);
      },
      (data) {
        return Right(
          List.from(
            data,
          ).map((e) => ProductModel.fromMap(e).toEntity()).toList(),
        );
      },
    );
  }

  @override
  Future<Either> getProductByTitle(String title) async {
    var returnedData = await sl<ProductDataService>().getProductByTitle(title);
    return returnedData.fold(
      (error) {
        return Left(error);
      },
      (data) {
        return Right(
          List.from(
            data,
          ).map((e) => ProductModel.fromMap(e).toEntity()).toList(),
        );
      },
    );
  }

  @override
  Future<Either> addOrRemoveFavoriteProduct(
    ProductEnttity productEnttity,
  ) async {
    var returnedData = await sl<ProductDataService>()
        .addOrRemoveFavoriteProduct(productEnttity);
    return returnedData.fold(
      (error) {
        return Left(error);
      },
      (data) {
        return Right(data);
      },
    );
  }

  @override
  Future<bool> isFavorite(String productId) async {
    return await sl<ProductDataService>().isFavorite(productId);
  }

  @override
  Future<Either> getFavoriteProducts() async {
    var returnedData = await sl<ProductDataService>().getFavoriteProducts();
    return returnedData.fold(
      (error) {
        return Left(error);
      },
      (data) {
        return Right(
          List.from(
            data,
          ).map((e) => ProductModel.fromMap(e).toEntity()).toList(),
        );
      },
    );
  }
}
