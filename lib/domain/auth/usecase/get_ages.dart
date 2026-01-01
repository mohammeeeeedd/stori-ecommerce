import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce/core/usecase/usecase.dart';
import 'package:flutter_ecommerce/domain/auth/reposatory/auth_repo.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class GetAgesUsecase implements UseCase<Either, dynamic> {
  @override
  Future<Either> call({dynamic params}) async {
    return await sl<AuthRepo>().getAges();
  }
}
