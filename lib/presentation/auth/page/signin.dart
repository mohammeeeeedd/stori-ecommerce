import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/common/widgets/appbar/app_bar.dart';
import 'package:flutter_ecommerce/common/widgets/button/basic_app_button.dart';
import 'package:flutter_ecommerce/common/helper/navegator/app_navigator.dart';
import 'package:flutter_ecommerce/core/utils/custom_text_form_field.dart';
import 'package:flutter_ecommerce/data/auth/models/signin_model.dart';
import 'package:flutter_ecommerce/presentation/auth/page/enter_password.dart';
import 'package:flutter_ecommerce/presentation/auth/page/signup.dart';

class SigninPage extends StatefulWidget {
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
  final TextEditingController _emailCon = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailCon.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(hideBack: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _signtext(),
              const SizedBox(height: 20),
              _emailfield(),
              const SizedBox(height: 20),
              _continuebutton(),
              const SizedBox(height: 20),
              _createAcount(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _signtext() {
    return const Text(
      "Sign in",
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
    );
  }

  Widget _emailfield() {
    return CustomTextFormField(
      textInputType: TextInputType.emailAddress,
      hintText: "Enter your email",
      controller: _emailCon,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter some text';
        }
        return null;
      },
      autovalidateMode: AutovalidateMode.onUserInteraction, // <-- هنا
    );
  }

  Widget _continuebutton() {
    return BasicAppButton(
      title: "Continue",
      onPressed: () {
        if (_formKey.currentState!.validate()) {
          AppNavigator.push(
            context,
            PasswordPage(signinModel: SigninModel(email: _emailCon.text)),
          );
        }
      },
    );
  }

  Widget _createAcount() {
    return RichText(
      text: TextSpan(
        text: "Don't have an account? ",
        style: const TextStyle(color: Colors.white),
        children: [
          TextSpan(
            text: "Create an account",
            recognizer:
                TapGestureRecognizer()
                  ..onTap = () {
                    AppNavigator.push(context, SignupPage());
                  },
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.underline,
            ),
          ),
        ],
      ),
    );
  }
}
