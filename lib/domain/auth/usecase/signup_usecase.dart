import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce/core/usecase/usecase.dart';
import 'package:flutter_ecommerce/data/auth/models/user_creation_req.dart';
import 'package:flutter_ecommerce/domain/auth/reposatory/auth_repo.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class SignupUsecase implements UseCase<Either, UserCreationReq> {
  @override
  Future<Either> call({UserCreationReq? params}) async {
    return await sl<AuthRepo>().signuprepo(params!);
  }
}
