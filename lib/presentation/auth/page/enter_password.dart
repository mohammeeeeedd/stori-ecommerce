import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/bloc/botton/bloc_cubit.dart';
import 'package:flutter_ecommerce/common/bloc/botton/bloc_state.dart';
import 'package:flutter_ecommerce/common/widgets/appbar/app_bar.dart';
import 'package:flutter_ecommerce/common/helper/navegator/app_navigator.dart';
import 'package:flutter_ecommerce/common/widgets/button/basic_reactive_bottom.dart';
import 'package:flutter_ecommerce/core/utils/custom_text_form_field.dart';
import 'package:flutter_ecommerce/data/auth/models/signin_model.dart';
import 'package:flutter_ecommerce/domain/auth/usecase/signin_usecase.dart';
import 'package:flutter_ecommerce/presentation/Home/features/home/presentation/navigation/widgets/Main_View.dart';
import 'package:flutter_ecommerce/presentation/auth/page/forgot_password.dart';

class PasswordPage extends StatefulWidget {
  PasswordPage({super.key, required this.signinModel});
  final SigninModel signinModel;

  @override
  State<PasswordPage> createState() => _PasswordPageState();
}

class _PasswordPageState extends State<PasswordPage> {
  final TextEditingController _passwordCon = TextEditingController();
  bool _obscureText = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(),
      body: SingleChildScrollView(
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
                AppNavigator.pushAndRemove(context, MainView());
              }
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _passwordtext(context),
                SizedBox(height: 20),
                _passwordfield(context),
                SizedBox(height: 20),
                _continuebutton(context),
                SizedBox(height: 20),
                _forgotpassword(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _passwordtext(BuildContext context) {
    return Text(
      "Password",
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
    );
  }

  Widget _passwordfield(BuildContext context) {
    return CustomTextFormField(
      controller: _passwordCon,
      obscureText: _obscureText,
      textInputType: TextInputType.text,
      hintText: "Enter your password",
      validator: (value) {
        if (value == null || value.isEmpty) return 'Please enter some text';
        return null;
      },
      autovalidateMode: AutovalidateMode.onUserInteraction,
      suffixIcon: IconButton(
        icon: Icon(_obscureText ? Icons.visibility_off : Icons.visibility),
        onPressed: () {
          setState(() {
            _obscureText = !_obscureText; // تغيير الحالة عند الضغط
          });
        },
      ),
    );
  }

  Widget _continuebutton(BuildContext context) {
    return Builder(
      builder: (context) {
        return BasicReactiveBottom(
          title: "Continue",
          onPressed: () {
            widget.signinModel.password = _passwordCon.text;
            context.read<ButtonCubit>().execute(
              useCase: SigninUsecase(),
              params: widget.signinModel,
            );
          },
        );
      },
    );
  }

  Widget _forgotpassword(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: "forgot password ? ",
        children: [
          TextSpan(
            text: "Resset password",
            recognizer:
                TapGestureRecognizer()
                  ..onTap = () {
                    AppNavigator.push(context, ForgotPassword());
                  },
            style: TextStyle(
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.underline,
            ),
          ),
        ],
      ),
    );
  }
}
