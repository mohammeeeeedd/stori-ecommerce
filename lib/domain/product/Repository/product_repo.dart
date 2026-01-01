import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce/domain/product/Entities/product_enttity.dart';

abstract class ProductRepository {
  Future<Either> getTopSelling();
  Future<Either> getNewIn();
  Future<Either> getProductByCategoryId(String categoryId);
  Future<Either> getProductByTitle(String title);
  Future<Either> addOrRemoveFavoriteProduct(ProductEnttity productEnttity);
  Future<bool> isFavorite(String productId);
  Future<Either> getFavoriteProducts();
}
