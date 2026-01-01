import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce/data/auth/datasources/aut_firebase_service.dart';
import 'package:flutter_ecommerce/data/auth/models/signin_model.dart';
import 'package:flutter_ecommerce/data/auth/models/user_creation_req.dart';
import 'package:flutter_ecommerce/data/auth/models/user_model.dart';
import 'package:flutter_ecommerce/domain/auth/reposatory/auth_repo.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class AuthReposatoryImp extends AuthRepo {
  @override
  Future<Either> signuprepo(UserCreationReq user) async {
    return await sl<AuthFirebaseService>().signup(user);
  }

  @override
  Future<Either> getAges() async {
    return await sl<AuthFirebaseService>().getAges();
  }

  @override
  Future<Either> signinrepo(SigninModel user) async {
    return await sl<AuthFirebaseService>().signinfire(user);
  }

  @override
  Future<Either> sendPasswordResetEmailRepo(String email) async {
    return await sl<AuthFirebaseService>().sendPasswordResetEmailfire(email);
  }

  @override
  Future<bool> isloaddingRepo() async {
    return await sl<AuthFirebaseService>().isloddingfire();
  }

  @override
  Future<Either> getUser() async {
    var user = await sl<AuthFirebaseService>().getUser();
    return user.fold(
      (error) {
        return Left(error);
      },
      (data) {
        return Right(
          UserModel.fromMap(data).toEntity(),
        ); // UserModel.fromJson(data).toEntity
      },
    );
  }

  @override
  Future<Either> logout() async {
    return await sl<AuthFirebaseService>().logout();
  }
}
