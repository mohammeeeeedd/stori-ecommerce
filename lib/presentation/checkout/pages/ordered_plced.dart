import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/common/helper/navegator/app_navigator.dart';
import 'package:flutter_ecommerce/common/widgets/button/basic_app_button.dart';
import 'package:flutter_ecommerce/core/configs/assets/app_images.dart';
import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart';
import 'package:flutter_ecommerce/presentation/Home/features/home/presentation/navigation/widgets/Main_View.dart';
import 'package:flutter_ecommerce/presentation/Home/features/home/presentation/pages/home.dart';

class OrderedPlced extends StatelessWidget {
  const OrderedPlced({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Align(
            alignment: Alignment.center,
            child: Image.asset(AppImages.orderPlaced),
          ),
          SizedBox(height: 60),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 300,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                color: AppColors.secondBackground,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Ordered Placed Successfully",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  SizedBox(height: 30),
                  BasicAppButton(
                    onPressed: () {
                      AppNavigator.pushAndRemove(context, const MainView());
                    },
                    title: "Go to Home",
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
