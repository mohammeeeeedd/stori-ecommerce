import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce/core/usecase/usecase.dart';
import 'package:flutter_ecommerce/domain/auth/reposatory/auth_repo.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class SendPasswordResetEmailUseCase implements UseCase<Either, String> {
  @override
  Future<Either> call({String? params}) async {
    return await sl<AuthRepo>().sendPasswordResetEmailRepo(params!);
  }
}
