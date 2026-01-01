import 'package:flutter_ecommerce/domain/order/entity/product_order_entity.dart';

abstract class DisplayProductCartState {}

class LoadingDisplayProductCartState extends DisplayProductCartState {}

class LoadedDisplayProductCartState extends DisplayProductCartState {
  final List<ProductOrderEntity> products;
  LoadedDisplayProductCartState({required this.products});
}

class ErrorDisplayProductCartState extends DisplayProductCartState {
  final String errorMessage;

  ErrorDisplayProductCartState({required this.errorMessage});
}
