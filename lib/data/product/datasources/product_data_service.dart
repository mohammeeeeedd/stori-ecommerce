import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_ecommerce/data/product/models/product_model.dart';
import 'package:flutter_ecommerce/domain/product/Entities/product_enttity.dart';

abstract class ProductDataService {
  Future<Either> getTopSelling();
  Future<Either> getNewIn();
  Future<Either> getProductByCategoryId(String categoryId);
  Future<Either> getProductByTitle(String title);
  Future<Either> addOrRemoveFavoriteProduct(ProductEnttity productEnttity);
  Future<bool> isFavorite(String productId);
  Future<Either> getFavoriteProducts();
}

class ProductDataServiceImp extends ProductDataService {
  @override
  Future<Either> getTopSelling() async {
    try {
      var returnedData =
          await FirebaseFirestore.instance
              .collection('Products')
              .where('salesNumber', isGreaterThanOrEqualTo: 20)
              .get();
      return Right(returnedData.docs.map((e) => e.data()).toList());
    } catch (e) {
      return const Left('Please try again');
    }
  }

  @override
  @override
  Future<Either> getNewIn() async {
    try {
      print('⏳ Starting getNewIn()...');

      // جرب التاريخ يكون أوسع شوية علشان تتأكد إن بيجيب داتا
      var returnedData =
          await FirebaseFirestore.instance
              .collection('Products')
              .where(
                'createdDate',
                isGreaterThanOrEqualTo: Timestamp.fromDate(
                  DateTime(2024, 01, 01),
                ),
              )
              .get();

      print('✅ New In count: ${returnedData.docs.length}');

      if (returnedData.docs.isEmpty) {
        print('⚠️ No products found for New In.');
      } else {
        // اطبع أول منتج كعينة علشان تتأكد من البيانات
        print('🧾 First product: ${returnedData.docs.first.data()}');
      }

      return Right(returnedData.docs.map((e) => e.data()).toList());
    } catch (e, s) {
      print('❌ Error in getNewIn(): $e');
      print(s);
      return Left("Please try again");
    }
  }

  @override
  Future<Either> getProductByCategoryId(String categoryId) async {
    try {
      var returnedData =
          await FirebaseFirestore.instance
              .collection('Products')
              .where('categoryId', isEqualTo: categoryId)
              .get();
      return Right(returnedData.docs.map((e) => e.data()).toList());
    } catch (e) {
      return Left("Please try again");
    }
  }

  @override
  Future<Either> getProductByTitle(String title) async {
    try {
      var returnedData =
          await FirebaseFirestore.instance
              .collection('Products')
              .where('title', isGreaterThanOrEqualTo: title)
              .get();
      return right(returnedData.docs.map((e) => e.data()).toList());
    } catch (e) {
      return Left("Please try again");
    }
  }

  @override
  Future<Either> addOrRemoveFavoriteProduct(
    ProductEnttity productEnttity,
  ) async {
    try {
      var user = FirebaseAuth.instance.currentUser;
      var returnedData =
          await FirebaseFirestore.instance
              .collection('Users')
              .doc(user?.uid)
              .collection('Favorites')
              .where('productId', isEqualTo: productEnttity.productId)
              .get();
      if (returnedData.docs.isNotEmpty) {
        await returnedData.docs.first.reference.delete();
        return Right(false);
      } else {
        await FirebaseFirestore.instance
            .collection('Users')
            .doc(user?.uid)
            .collection('Favorites')
            .add(productEnttity.toModel().toMap());
        return Right(true);
      }
    } catch (e) {
      return Left("Please try again");
    }
  }

  @override
  Future<bool> isFavorite(String productId) async {
    try {
      var user = FirebaseAuth.instance.currentUser;
      var returnedData =
          await FirebaseFirestore.instance
              .collection('Users')
              .doc(user?.uid)
              .collection('Favorites')
              .where('productId', isEqualTo: productId)
              .get();
      if (returnedData.docs.isNotEmpty) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  @override
  Future<Either> getFavoriteProducts() async {
    var user = FirebaseAuth.instance.currentUser;
    var returneddata =
        await FirebaseFirestore.instance
            .collection("Users")
            .doc(user?.uid)
            .collection("Favorites")
            .get();
    return Right(returneddata.docs.map((e) => e.data()).toList());
  }
}
