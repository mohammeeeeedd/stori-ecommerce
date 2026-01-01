import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce/data/auth/models/signin_model.dart';
import 'package:flutter_ecommerce/data/auth/models/user_creation_req.dart';

abstract class AuthRepo {
  Future<Either> signuprepo(UserCreationReq user);
  Future<Either> signinrepo(SigninModel user);
  Future<Either> sendPasswordResetEmailRepo(String email);
  Future<bool> isloaddingRepo();
  Future<Either> getAges();
  Future<Either> getUser();
  Future<Either> logout();
}
