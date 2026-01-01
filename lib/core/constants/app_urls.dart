import 'package:flutter/material.dart';

class AppUrl {
  static const storageBase =
      'https://firebasestorage.googleapis.com/v0/b/ecommerce-0101.appspot.com/o/';
  static const categoryImage = '${storageBase}Categories%2FImages%2F';
  static const productImage = '${storageBase}Products%2FImages%2F';
  static const alt = '?alt=media';
}

double width(context) => MediaQuery.of(context).size.width;
double height(context) => MediaQuery.of(context).size.height;
