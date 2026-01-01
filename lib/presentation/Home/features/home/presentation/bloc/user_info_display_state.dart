import 'package:flutter_ecommerce/domain/auth/Entity/user_entity.dart';

abstract class UserInfoDisplayState {}

class UserInfoloading extends UserInfoDisplayState {}

class UserInfoLoaded extends UserInfoDisplayState {
  final UserEntity userEntity;
  UserInfoLoaded({required this.userEntity});
}

class UserInfoError extends UserInfoDisplayState {}
