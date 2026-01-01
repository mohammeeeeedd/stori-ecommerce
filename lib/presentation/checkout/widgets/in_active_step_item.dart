import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart';

class InActiveStepItem extends StatelessWidget {
  const InActiveStepItem({super.key, required this.text, required this.index});
  final String text;
  final String index;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 10,
          backgroundColor: AppColors.secondBackground,
          child: Center(
            child: Text(
              index,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, height: 1),
            ),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
