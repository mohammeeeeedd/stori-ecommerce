// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_ecommerce/data/product/models/product_color_model.dart';
import 'package:flutter_ecommerce/domain/product/Entities/product_enttity.dart';

class ProductModel {
  final String categoryId;
  final List<ProductColorModel> colors;
  final Timestamp createdDate;
  final num discountedPrice;
  final int gender;
  final List<String> image;
  final num price;
  final List<String> sizes; // نخزن كل حاجة كنص
  final String productId;
  final int salesNumber;
  final String title;

  ProductModel({
    required this.categoryId,
    required this.colors,
    required this.createdDate,
    required this.discountedPrice,
    required this.gender,
    required this.image,
    required this.price,
    required this.sizes,
    required this.productId,
    required this.salesNumber,
    required this.title,
  });

  // تحويل من Map (من Firestore) لكائن ProductModel
  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      categoryId: map['categoryId']?.toString() ?? '',
      colors:
          (map['colors'] as List<dynamic>? ?? [])
              .map(
                (x) => ProductColorModel.fromMap(Map<String, dynamic>.from(x)),
              )
              .toList(),
      createdDate: map['createdDate'] as Timestamp,
      discountedPrice: map['discountedPrice'] ?? 0,
      gender: map['gender'] ?? 0,
      image:
          map['image'] is List
              ? List<String>.from(map['image'].map((e) => e.toString()))
              : [map['image'].toString()],
      price: map['price'] ?? 0,
      sizes:
          map['sizes'] is List
              ? List<String>.from(
                map['sizes'].map((e) => e.toString()), // كل حاجة تتحول لنص
              )
              : [map['sizes'].toString()],
      productId: map['productId']?.toString() ?? '',
      salesNumber: map['salesNumber'] ?? 0,
      title: map['title']?.toString() ?? '',
    );
  }

  // تحويل من ProductModel إلى Map (لإرسال Firestore)
  Map<String, dynamic> toMap() {
    return {
      'categoryId': categoryId,
      'colors': colors.map((x) => x.toMap()).toList(),
      'createdDate': createdDate,
      'discountedPrice': discountedPrice,
      'gender': gender,
      'image': image.map((e) => e.toString()).toList(),
      'price': price,
      'sizes': sizes.map((e) => e.toString()).toList(),
      'productId': productId,
      'salesNumber': salesNumber,
      'title': title,
    };
  }

  // لتحويل النصوص اللي تمثل أرقام لقائمة أرقام عند الحاجة
  List<int> get sizesAsNumbers =>
      sizes.map((s) => int.tryParse(s) ?? 0).toList();
}

extension ProductXModel on ProductModel {
  ProductEnttity toEntity() {
    return ProductEnttity(
      categoryId: categoryId,
      colors: colors.map((e) => e.toEntity()).toList(),
      createdDate: createdDate,
      discountedPrice: discountedPrice,
      gender: gender,
      image: image,
      price: price,
      sizes: sizes,
      productId: productId,
      salesNumber: salesNumber,
      title: title,
    );
  }
}

extension ProductModelX on ProductEnttity {
  ProductModel toModel() {
    return ProductModel(
      categoryId: categoryId,
      colors: colors.map((e) => e.toModel()).toList(),
      createdDate: createdDate,
      discountedPrice: discountedPrice,
      gender: gender,
      image: image,
      price: price,
      sizes: sizes,
      productId: productId,
      salesNumber: salesNumber,
      title: title,
    );
  }
}
