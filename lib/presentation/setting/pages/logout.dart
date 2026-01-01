import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/helper/navegator/app_navigator.dart';
import 'package:flutter_ecommerce/l10n/app_localizations.dart';
import 'package:flutter_ecommerce/presentation/auth/bloc/logout_cubit.dart';
import 'package:flutter_ecommerce/presentation/auth/bloc/logout_states.dart';
import 'package:flutter_ecommerce/presentation/auth/page/signin.dart';

class LogoutPage extends StatelessWidget {
  const LogoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LogoutCubit(),
      child: BlocConsumer<LogoutCubit, LogoutStates>(
        listener: (context, state) {
          if (state is LogoutSuccess) {
            AppNavigator.pushAndRemove(context, const SigninPage());
          }
          if (state is LogoutError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('Logout failed')));
          }
        },
        builder: (context, state) {
          return SizedBox(
            height: 115,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Spacer(), // يدفع الزر لأسفل
                  state is LogoutLoading
                      ? const CircularProgressIndicator()
                      : SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () => _showLogoutDialog(context),
                          child: Text(
                            AppLocalizations.of(context)!.logout,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    final logoutCubit = BlocProvider.of<LogoutCubit>(context, listen: false);

    showDialog(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            title: const Text('Confirm Logout'),
            content: const Text('Are you sure you want to log out?'),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext); // إغلاق الـ Dialog
                },
                child: const Text(
                  'Cancel',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                ),
                onPressed: () {
                  Navigator.pop(dialogContext); // قفل الرسالة
                  logoutCubit.logout(); // استخدم الـ cubit من context الأصلي
                },
                child: Text(
                  AppLocalizations.of(context)!.logout,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
    );
  }
}
