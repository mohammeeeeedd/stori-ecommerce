import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/presentation/onBoarding/bloc/onboarding_cubit.dart';
import 'package:flutter_ecommerce/presentation/onBoarding/bloc/onboarding_state.dart';
import 'on_boarding_view_body.dart';
import 'package:flutter_ecommerce/presentation/auth/page/signin.dart';
import 'package:flutter_ecommerce/presentation/Home/features/home/presentation/navigation/widgets/Main_View.dart';

class Onbording extends StatelessWidget {
  const Onbording({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CubitonBoarding, OnBoardingState>(
      builder: (context, state) {
        if (state is LoadingOnBording) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is ShowOnboarding) {
          return const OnBoardingViewBody();
        }

        if (state is AuthenticatedOnBoarding) {
          return MainView();
        }

        if (state is UnAuthenticatedOnBoarding) {
          return SigninPage();
        }

        return const SizedBox.shrink();
      },
    );
  }
}
