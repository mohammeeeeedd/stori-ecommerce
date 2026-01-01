import 'package:flutter_ecommerce/core/usecase/usecase.dart';
import 'package:flutter_ecommerce/domain/auth/reposatory/auth_repo.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class IsloaddingUsecase implements UseCase<bool, dynamic> {
  @override
  Future<bool> call({params}) async {
    return await sl<AuthRepo>().isloaddingRepo();
  }
}
