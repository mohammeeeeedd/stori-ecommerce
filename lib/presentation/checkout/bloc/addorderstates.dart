import 'package:equatable/equatable.dart';

abstract class AddOrderState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AddOrderInitial extends AddOrderState {}

class AddOrderLoading extends AddOrderState {}

class AddOrderSuccess extends AddOrderState {}

class AddOrderFailure extends AddOrderState {
  final String message;
  AddOrderFailure(this.message);

  @override
  List<Object?> get props => [message];
}
