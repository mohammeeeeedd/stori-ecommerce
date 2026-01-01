import 'package:flutter_ecommerce/domain/product/Entities/product_enttity.dart';

abstract class ProductDisplayStates {}

class ProductDisplayInitial extends ProductDisplayStates {}

class ProductDisplayLoading extends ProductDisplayStates {}

class ProductDisplayLoaded extends ProductDisplayStates {
  final List<ProductEnttity> products;
  ProductDisplayLoaded({required this.products});
}

class ProductDisplayError extends ProductDisplayStates {}
