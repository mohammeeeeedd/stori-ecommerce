import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/common/widgets/appbar/app_bar.dart';
import 'package:flutter_ecommerce/common/helper/navegator/app_navigator.dart';
import 'package:flutter_ecommerce/core/utils/custom_text_form_field.dart';
import 'package:flutter_ecommerce/presentation/auth/page/cotinue_buttom.dart';
import 'package:flutter_ecommerce/presentation/auth/page/signin.dart';

class SignupPage extends StatefulWidget {
  SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _firstNameCon = TextEditingController();

  final TextEditingController _lastNameCon = TextEditingController();

  final TextEditingController _emailCon = TextEditingController();

  final TextEditingController _passwordCon = TextEditingController();

  @override
  void dispose() {
    _firstNameCon.dispose();
    _lastNameCon.dispose();
    _emailCon.dispose();
    _passwordCon.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _signText(),
              const SizedBox(height: 20),
              _firstNameField(),
              const SizedBox(height: 20),
              _lastNameField(),
              const SizedBox(height: 20),
              _emailfield(context),
              const SizedBox(height: 20),
              _passwordField(context),
              const SizedBox(height: 20),
              ContinueButton(
                formKey: _formKey,
                firstNameCon: _firstNameCon,
                lastNameCon: _lastNameCon,
                emailCon: _emailCon,
                passwordCon: _passwordCon,
              ),
              const SizedBox(height: 20),
              _createAcount(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _signText() {
    return const Text(
      'Create Account',
      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    );
  }

  Widget _firstNameField() {
    return CustomTextFormField(
      textInputType: TextInputType.name,
      hintText: "Enter your First Name",
      controller: _firstNameCon,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter some text';
        }
        return null;
      },
      autovalidateMode: AutovalidateMode.onUserInteraction, // <-- هنا
    );
  }

  Widget _lastNameField() {
    return CustomTextFormField(
      textInputType: TextInputType.name,
      hintText: "Enter your Last Name",
      controller: _lastNameCon,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter some text';
        }
        return null;
      },
      autovalidateMode: AutovalidateMode.onUserInteraction, // <-- هنا
    );
  }

  Widget _emailfield(BuildContext context) {
    return CustomTextFormField(
      textInputType: TextInputType.emailAddress,
      hintText: "Enter your email",
      controller: _emailCon,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter some text';
        }
        if (!RegExp(r'^[\w-.]+@[\w-]+\.[a-zA-Z]{2,}$').hasMatch(value)) {
          return 'Enter a valid email address';
        }
        return null;
      },
      autovalidateMode: AutovalidateMode.onUserInteraction, // <-- هنا
    );
  }

  // Widget _emailfield() {
  Widget _passwordField(BuildContext context) {
    return CustomTextFormField(
      textInputType: TextInputType.visiblePassword,
      hintText: "Enter your Password",
      controller: _passwordCon,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter some text';
        }
        return null;
      },
      autovalidateMode: AutovalidateMode.onUserInteraction, // <-- هنا
    );
  }

  Widget _createAcount(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: "Do you have an account? ",
        children: [
          TextSpan(
            text: "Signin",
            recognizer:
                TapGestureRecognizer()
                  ..onTap = () {
                    AppNavigator.push(context, SigninPage());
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
