import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_ecommerce/data/order/datasources/noti_service.dart';
import 'package:flutter_ecommerce/data/order/models/add_to_cart_req.dart';
import 'package:flutter_ecommerce/data/order/models/order_registeration_req.dart';
import 'package:flutter_ecommerce/presentation/Home/features/home/presentation/widgets/header.dart';

abstract class OrderFirebaseService {
  Future<Either> addToCart(AddToCartReq addToCartReq);
  Future<Either> getProductCart();
  Future<Either> removeFromCart(String id);
  Future<Either> orderregisteration(OrderRegisterationReq orders);
  Future<Either> getOrders();
}

class OrderFirebaseServiceImp implements OrderFirebaseService {
  @override
  Future<Either> addToCart(AddToCartReq addToCartReq) async {
    try {
      var user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        print("❌ No user logged in!");
        return Left("User not logged in");
      }

      print("🟢 Adding to Firestore for user: ${user.uid}");

      await FirebaseFirestore.instance
          .collection('Users')
          .doc(user.uid)
          .collection('Cart')
          .add(addToCartReq.toMap());

      print("✅ Added to Firestore successfully!");

      // بعد الإضافة، حدث قيمة الـ cartCount
      cartCount.value += 1;

      await NotificationService.showNotification(
        title: "Added to Cart",
        body: "${addToCartReq.productTitle} has been added!",
      );

      return Right('add to cart was successful');
    } catch (e) {
      print("❌ Firestore Error: $e");
      return Left(e.toString());
    }
  }

  @override
  Future<Either> getProductCart() async {
    try {
      var user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        print("❌ No user logged in!");
        return Left("User not logged in");
      }
      var returneddata =
          await FirebaseFirestore.instance
              .collection("Users")
              .doc(user.uid)
              .collection("Cart")
              .get();
      cartCount.value =
          returneddata.docs.length.clamp(0, double.infinity).toInt();
      List<Map> products = [];
      for (var item in returneddata.docs) {
        var data = item.data();
        data.addAll({'id': item.id});
        products.add(data);
      }
      return Right(products);
    } catch (e) {
      return Left("User not logged in");
    }
  }

  @override
  Future<Either> removeFromCart(String id) async {
    try {
      var user = FirebaseAuth.instance.currentUser;
      print(FirebaseAuth.instance.currentUser?.uid);

      if (user == null) {
        print("❌ No user logged in!");
        return Left("User not logged in");
      }
      await FirebaseFirestore.instance
          .collection("Users")
          .doc(user.uid)
          .collection("Cart")
          .doc(id)
          .delete();
      cartCount.value = (cartCount.value - 1).clamp(0, double.infinity).toInt();

      return Right("remove from cart was successful");
    } catch (e) {
      return Left("User not logged in");
    }
  }

  @override
  Future<Either> orderregisteration(OrderRegisterationReq orders) async {
    try {
      var user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        print("❌ No user logged in!");
        return Left("User not logged in");
      }
      var docRef = await FirebaseFirestore.instance
          .collection("Orders") // دلوقتي الأوردر برا اليوزر
          .add({
            ...orders.toMap(), // بيانات الأوردر
            'userId': user.uid, // ربط الأوردر باليوزر
          });
      await docRef.update({"id": docRef.id});
      for (var item in orders.products) {
        await FirebaseFirestore.instance
            .collection("Users")
            .doc(user.uid)
            .collection("Cart")
            .doc(item.id)
            .delete();
      }
      return Right("order registeration was successful");
    } catch (e) {
      return Left("User not logged in");
    }
  }

  @override
  Future<Either> getOrders() async {
    try {
      final currentUser = FirebaseAuth.instance.currentUser;
      var returnedData =
          await FirebaseFirestore.instance
              .collection('Orders')
              .where('userId', isEqualTo: currentUser?.uid)
              .get();
      return Right(returnedData.docs.map((e) => e.data()).toList());
    } catch (e) {
      return const Left('Please try again');
    }
  }
}
