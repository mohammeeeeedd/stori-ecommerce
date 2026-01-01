import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce/core/usecase/usecase.dart';
import 'package:flutter_ecommerce/data/auth/models/signin_model.dart';
import 'package:flutter_ecommerce/domain/auth/reposatory/auth_repo.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class SigninUsecase implements UseCase<Either, SigninModel> {
  @override
  Future<Either> call({SigninModel? params}) async {
    return await sl<AuthRepo>().signinrepo(params!);
  }
}
