import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/bloc/botton/bloc_cubit.dart';
import 'package:flutter_ecommerce/common/bloc/botton/bloc_state.dart';
import 'package:flutter_ecommerce/common/helper/navegator/app_navigator.dart';
import 'package:flutter_ecommerce/common/widgets/appbar/app_bar.dart';
import 'package:flutter_ecommerce/common/widgets/button/basic_reactive_bottom.dart';
import 'package:flutter_ecommerce/domain/auth/usecase/reset_password_usecase.dart';
import 'package:flutter_ecommerce/presentation/auth/page/password_reset_email_page.dart';

class ForgotPassword extends StatelessWidget {
  ForgotPassword({super.key});
  final TextEditingController _emailCon = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
        child: BlocProvider(
          create: (context) => ButtonCubit(),
          child: BlocListener<ButtonCubit, ButtonState>(
            listener: (context, state) {
              if (state is ButtonErrorState) {
                var snackBar = SnackBar(
                  content: Text(state.message),
                  behavior: SnackBarBehavior.floating,
                );
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              } else if (state is ButtonLoadedState) {
                AppNavigator.push(context, PasswordResetEmailPage());
              }
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _signtext(context),
                SizedBox(height: 20),
                _emailfield(context),
                SizedBox(height: 20),
                _continuebutton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _signtext(BuildContext context) {
    return Text(
      "Forgot Password",
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
    );
  }

  Widget _emailfield(BuildContext context) {
    return TextField(
      controller: _emailCon,
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        hintText: 'Enter your email',
      ),
    );
  }

  Widget _continuebutton() {
    return Builder(
      builder: (context) {
        return BasicReactiveBottom(
          title: "Continue",
          onPressed: () {
            final email = _emailCon.text.trim();

            // تحقق من أن الإيميل ليس فارغًا وأنه صحيح الشكل
            if (email.isEmpty || !email.contains('@')) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Please enter a valid email address'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
              return;
            }
            context.read<ButtonCubit>().execute(
              useCase: SendPasswordResetEmailUseCase(),
              params: email,
            );
          },
        );
      },
    );
  }
}
