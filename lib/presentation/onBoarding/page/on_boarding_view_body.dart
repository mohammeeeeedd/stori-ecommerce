import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_ecommerce/common/helper/navegator/app_navigator.dart';
import 'package:flutter_ecommerce/common/helper/shered_pref.dart';
import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart';
import 'package:flutter_ecommerce/presentation/Home/features/home/presentation/navigation/widgets/Main_View.dart';
import 'package:flutter_ecommerce/presentation/auth/page/signin.dart';
import 'package:flutter_ecommerce/presentation/onBoarding/widgets/first_screen.dart';
import 'package:flutter_ecommerce/presentation/onBoarding/widgets/second_screen.dart';
import 'package:flutter_ecommerce/presentation/onBoarding/widgets/third_screen.dart';

class OnBoardingViewBody extends StatefulWidget {
  const OnBoardingViewBody({super.key});

  @override
  State<OnBoardingViewBody> createState() => _OnBoardingViewBodyState();
}

class _OnBoardingViewBodyState extends State<OnBoardingViewBody> {
  final PageController _controller = PageController();
  int index = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> handleEndOnboarding() async {
    await Prefs.setBool("onboarding_seen", true); // لازم await
    bool isLoggedIn = FirebaseAuth.instance.currentUser != null;

    if (!mounted) return;

    if (isLoggedIn) {
      AppNavigator.push(context, MainView());
    } else {
      AppNavigator.pushreplacement(context, SigninPage());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (value) => setState(() => index = value),
                children: const [FirstScreen(), SecondScreen(), ThirdScreen()],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomIndicator(active: index == 0),
                const SizedBox(width: 5),
                CustomIndicator(active: index == 1),
                const SizedBox(width: 5),
                CustomIndicator(active: index == 2),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: handleEndOnboarding,
                    child: Text(
                      index == 2 ? "Register" : "Skip",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      if (index == 2) {
                        handleEndOnboarding();
                      } else {
                        _controller.nextPage(
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text(
                        index == 2 ? "Login" : "Next",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomIndicator extends StatelessWidget {
  const CustomIndicator({super.key, required this.active});
  final bool active;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: active ? AppColors.primary : AppColors.secondBackground,
      ),
      width: active ? 30 : 10,
      height: 10,
    );
  }
}
