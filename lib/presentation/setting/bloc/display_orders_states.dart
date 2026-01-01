import 'package:flutter_ecommerce/domain/order/entity/order_entity.dart';

abstract class DisplayOrdersStates {}

class DisplayOrdersLoading extends DisplayOrdersStates {}

class DisplayOrdersLoaded extends DisplayOrdersStates {
  final List<OrderEntity> orders;
  DisplayOrdersLoaded({required this.orders});
}

class DisplayOrdersError extends DisplayOrdersStates {
  final String message;
  DisplayOrdersError({required this.message});
}
