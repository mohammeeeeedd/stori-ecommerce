import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart';

abstract class AppDecorations {
  static var greyBoxDecoration = ShapeDecoration(
    color: AppColors.secondBackground, // AppColors.
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
  );
}
