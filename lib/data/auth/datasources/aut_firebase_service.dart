import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_ecommerce/data/auth/models/signin_model.dart';
import 'package:flutter_ecommerce/data/auth/models/user_creation_req.dart';

abstract class AuthFirebaseService {
  Future<Either> signup(UserCreationReq user);
  Future<Either> signinfire(SigninModel user);
  Future<Either> sendPasswordResetEmailfire(String email);
  Future<bool> isloddingfire();
  Future<Either> getAges();
  Future<Either> getUser();
  Future<Either> logout();
}

class AuthFirebaseServiceImp implements AuthFirebaseService {
  @override
  Future<Either> signup(UserCreationReq user) async {
    try {
      var returneddata = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: user.email!,
            password: user.password!,
          );
      await returneddata.user!.sendEmailVerification();
      await FirebaseFirestore.instance
          .collection('Users')
          .doc(returneddata.user!.uid)
          .set({
            "firstName": user.firstname,
            "lastName": user.lastname,
            "email": user.email,
            "gender": user.gender,
            "age": user.age,
            "image": "",
          });
      return Right('sign up was successful');
    } on FirebaseAuthException catch (e) {
      String message = '';
      if (e.code == 'weak-password') {
        message = 'The password provided is too weak.';
      } else if (e.code == 'email-already-in-use') {
        message = 'The account already exists for that email.';
      }
      return Left(message);
    }
  }

  @override
  Future<Either> getAges() async {
    try {
      var returneddata =
          await FirebaseFirestore.instance.collection('Ages').get();
      return Right(returneddata.docs);
    } catch (e) {
      return Left("try again later");
    }
  }

  @override
  Future<Either> signinfire(SigninModel user) async {
    try {
      var userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
            email: user.email!,
            password: user.password!,
          );

      if (!userCredential.user!.emailVerified) {
        return Left("Please verify your email before signing in.");
      }
      return Right("sign in was successful"); // Right تعني النجاح
    } on FirebaseAuthException catch (e) {
      String message = "";
      if (e.code == 'user-not-found') {
        message = "No user found for that email.";
      } else if (e.code == 'wrong-password') {
        message = "Wrong password provided for that user.";
      }
      return Left(message); // Left تعني الخطأ
    }
  }

  @override
  Future<Either> sendPasswordResetEmailfire(String email) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      return Right("password reset email sent successfully");
    } catch (e) {
      return left("try again later");
    }
  }

  @override
  Future<bool> isloddingfire() async {
    if (FirebaseAuth.instance.currentUser != null) {
      return true;
    } else {
      return false;
    }
  }

  @override
  Future<Either> getUser() async {
    try {
      var currentuser = FirebaseAuth.instance.currentUser;
      var returneddata =
          await FirebaseFirestore.instance
              .collection('Users')
              .doc(currentuser?.uid)
              .get();
      return Right(returneddata.data());
    } catch (e) {
      return Left("try again later");
    }
  }

  @override
  Future<Either> logout() async {
    try {
      await FirebaseAuth.instance.signOut();
      return Right("logout was successful");
    } catch (e) {
      return Left("try again later");
    }
  }
}

Future<Either> updateUserImage(String imageUrl) async {
  try {
    var currentuser = FirebaseAuth.instance.currentUser;

    await FirebaseFirestore.instance
        .collection('Users')
        .doc(currentuser!.uid)
        .update({"image": imageUrl});

    return Right("updated");
  } catch (e) {
    return Left("try again later");
  }
}
