import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/bloc/botton/bloc_cubit.dart';
import 'package:flutter_ecommerce/common/bloc/botton/bloc_state.dart';
import 'package:flutter_ecommerce/common/helper/bottomsheet/app_bottom_sheet.dart';
import 'package:flutter_ecommerce/common/widgets/appbar/app_bar.dart';
import 'package:flutter_ecommerce/common/widgets/button/basic_reactive_bottom.dart';
import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart';
import 'package:flutter_ecommerce/data/auth/models/user_creation_req.dart';
import 'package:flutter_ecommerce/domain/auth/usecase/signup_usecase.dart';
import 'package:flutter_ecommerce/presentation/auth/bloc/age_selection_cubit.dart';
import 'package:flutter_ecommerce/presentation/auth/bloc/ages_display_cubit.dart';
import 'package:flutter_ecommerce/presentation/auth/bloc/gender_selection_cubit.dart';
import 'package:flutter_ecommerce/presentation/auth/page/signin.dart';
import 'package:flutter_ecommerce/presentation/auth/widgets/ages.dart';

class GenderAndAgeSelectionPage extends StatelessWidget {
  const GenderAndAgeSelectionPage({super.key, required this.userCreationReq});
  final UserCreationReq userCreationReq;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BasicAppbar(),
      body: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => GenderSelectionCubit()),
          BlocProvider(create: (context) => AgeSelectionCubit()),
          BlocProvider(create: (context) => AgesDisplayCubit()),
          BlocProvider(create: (context) => ButtonCubit()),
        ],

        child: BlocListener<ButtonCubit, ButtonState>(
          listener: (context, state) {
            if (state is ButtonErrorState) {
              var snackBar = SnackBar(
                content: Text(state.message),
                behavior: SnackBarBehavior.floating,
              );
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            } else if (state is ButtonLoadedState) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Signup successful")),
              );
            }
          },
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 40,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _tellUs(),
                    const SizedBox(height: 30),
                    _genders(context),
                    const SizedBox(height: 30),
                    howOld(),
                    const SizedBox(height: 30),
                    _age(),
                  ],
                ),
              ),
              const Spacer(),
              _finishButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tellUs() {
    return const Text(
      'Tell us about yourself',
      style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
    );
  }

  Widget _genders(BuildContext context) {
    return BlocBuilder<GenderSelectionCubit, int>(
      builder: (context, state) {
        print("🔁 Gender UI rebuilt, current = $state");
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            genderTile(context, 1, 'women'),
            const SizedBox(width: 20),
            genderTile(context, 2, 'men'),
          ],
        );
      },
    );
  }

  Expanded genderTile(BuildContext context, int genderIndex, String gender) {
    final selectedIndex = BlocProvider.of<GenderSelectionCubit>(context).state;

    return Expanded(
      flex: 1,
      child: GestureDetector(
        onTap: () {
          context.read<GenderSelectionCubit>().selectGender(genderIndex);
        },
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            color:
                selectedIndex == genderIndex
                    ? AppColors.primary
                    : AppColors.secondBackground,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Center(
            child: Text(
              gender,
              style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
            ),
          ),
        ),
      ),
    );
  }

  Widget howOld() {
    return const Text(
      'How old are you?',
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
    );
  }

  Widget _age() {
    return BlocBuilder<AgeSelectionCubit, String>(
      builder: (context, state) {
        return GestureDetector(
          onTap: () {
            AppBottomSheet.display(
              context,
              MultiBlocProvider(
                providers: [
                  BlocProvider.value(value: context.read<AgeSelectionCubit>()),
                  BlocProvider.value(
                    value: context.read<AgesDisplayCubit>()..getAges(),
                  ),
                ],

                child: const Ages(),
              ),
            );
          },
          child: Container(
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.secondBackground,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text(state), const Icon(Icons.keyboard_arrow_down)],
            ),
          ),
        );
      },
    );
  }

  Widget _finishButton(BuildContext parentContext) {
    return Container(
      height: 100,
      color: AppColors.secondBackground,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Center(
        child: Builder(
          builder: (context) {
            return BasicReactiveBottom(
              onPressed: () {
                final genderIndex = context.read<GenderSelectionCubit>().state;
                final ageState = context.read<AgeSelectionCubit>().state;

                userCreationReq.gender = genderIndex == 1 ? 'female' : 'male';
                userCreationReq.age = ageState; // ✅ keep it as String

                context
                    .read<ButtonCubit>()
                    .execute(useCase: SignupUsecase(), params: userCreationReq)
                    .then((_) {
                      // بعد نجاح signup
                      Navigator.pushReplacement(
                        parentContext,
                        MaterialPageRoute(builder: (_) => SigninPage()),
                      );
                    });
              },
              title: 'Finish',
            );
          },
        ),
      ),
    );
  }
}
