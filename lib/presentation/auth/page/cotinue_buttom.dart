import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/common/helper/navegator/app_navigator.dart';
import 'package:flutter_ecommerce/common/widgets/button/basic_app_button.dart';
import 'package:flutter_ecommerce/data/auth/datasources/aut_firebase_service.dart';
import 'package:flutter_ecommerce/data/auth/models/user_creation_req.dart';
import 'package:flutter_ecommerce/presentation/auth/page/gender_age_selection.dart';

class ContinueButton extends StatelessWidget {
  // المفاتيح والمتحكمات (Controllers) للفورم
  final GlobalKey<FormState> formKey;
  final TextEditingController firstNameCon;
  final TextEditingController lastNameCon;
  final TextEditingController emailCon;
  final TextEditingController passwordCon;

  const ContinueButton({
    super.key,
    required this.formKey,
    required this.firstNameCon,
    required this.lastNameCon,
    required this.emailCon,
    required this.passwordCon,
  });

  @override
  Widget build(BuildContext context) {
    // متغير داخلي لحالة التحميل (Progress Indicator)
    bool isLoading = false;

    return StatefulBuilder(
      // StatefulBuilder يسمح بتحديث الزر بدون تحويل الكلاس كله لـ StatefulWidget
      builder: (context, setState) {
        return BasicAppButton(
          // يظهر "Continue" إذا مش في حالة تحميل، وإلا يظهر CircularProgressIndicator
          title: isLoading ? '' : 'Continue',
          onPressed: () async {
            // التحقق من صحة الفورم
            if (formKey.currentState!.validate()) {
              // وضع الزر في حالة تحميل
              setState(() => isLoading = true);

              // إنشاء كائن المستخدم من القيم الموجودة في TextEditingControllers
              final userCreation = UserCreationReq(
                firstname: firstNameCon.text,
                lastname: lastNameCon.text,
                email: emailCon.text,
                password: passwordCon.text,
              );

              // اظهار Progress Indicator في منتصف الشاشة
              showDialog(
                context: context,
                barrierDismissible: false, // منع اغلاقه عند الضغط خارج الديالوج
                builder:
                    (_) => const Center(child: CircularProgressIndicator()),
              );

              // إرسال بيانات التسجيل إلى Firebase
              final result = await AuthFirebaseServiceImp().signup(
                userCreation,
              );

              // اغلاق Progress Indicator بعد انتهاء العملية
              Navigator.of(context).pop();
              setState(() => isLoading = false);

              // التعامل مع نتيجة التسجيل
              result.fold(
                // حالة الخطأ
                (l) => ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l.toString()), // اظهار رسالة الخطأ
                  ),
                ),
                // حالة النجاح
                (r) => showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder:
                      (ctx) => AlertDialog(
                        title: const Text("Verify your email"),
                        content: const Text(
                          "Please check your email to verify your account",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              // اغلاق Dialog
                              Navigator.of(ctx).pop();
                              // الانتقال للصفحة التالية (اختيار العمر والجنس)
                              AppNavigator.push(
                                context,
                                GenderAndAgeSelectionPage(
                                  userCreationReq: userCreation,
                                ),
                              );
                            },
                            child: const Text("OK"),
                          ),
                        ],
                      ),
                ),
              );
            }
          },
          // عرض CircularProgressIndicator داخل الزر أثناء التحميل
          child:
              isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : null,
        );
      },
    );
  }
}
