import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart';

class AppBottomSheet {
  static Future<void> display(BuildContext context, Widget widget) {
    return showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(25),
          topLeft: Radius.circular(25),
        ),
      ),
      backgroundColor:
          Theme.of(context).brightness == Brightness.light
              ? Colors
                  .white // لو الثيم فاتح
              : AppColors.background, // لو الثيم غامق
      builder: (_) => widget,
    );
  }
}
