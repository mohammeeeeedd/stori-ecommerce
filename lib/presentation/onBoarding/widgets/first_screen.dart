import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,

      children: [
        Image.asset("assets/images/intro.png"),
        Text(
          'Discover Latest Trends',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
          child: Text(
            'Explore The newest fashion trends and find your unique style',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.secondBackground, fontSize: 20),
          ),
        ),
      ],
    );
  }
}
