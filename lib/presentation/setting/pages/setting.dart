import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart';
import 'package:flutter_ecommerce/presentation/setting/widgets/Adress/adress.dart';
import 'package:flutter_ecommerce/presentation/setting/widgets/payment/payment_page.dart';
import 'package:flutter_ecommerce/presentation/setting/widgets/profile/locale_provider.dart';
import 'package:flutter_ecommerce/presentation/setting/widgets/profile/profile_pic.dart';
import 'package:flutter_ecommerce/presentation/setting/widgets/my_favorites_tile.dart';
import 'package:flutter_ecommerce/presentation/setting/widgets/my_orders_tile.dart';
import 'package:flutter_ecommerce/presentation/setting/pages/logout.dart';
import 'package:provider/provider.dart';
import 'package:flutter_ecommerce/l10n/app_localizations.dart';

class MySettingPage extends StatefulWidget {
  const MySettingPage({super.key});

  @override
  State<MySettingPage> createState() => _MySettingPageState();
}

class _MySettingPageState extends State<MySettingPage> {
  String firstName = "";
  String lastName = "";
  String email = "";
  String phone = "";
  String imageUrl = "";
  String userAddress = ""; // <--- هنا عرفنا المتغير
  String? savedCardLast4;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  Future<void> loadUserData() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      final doc =
          await FirebaseFirestore.instance.collection('Users').doc(uid).get();
      if (doc.exists) {
        final data = doc.data()!;
        setState(() {
          firstName = data['firstName'] ?? "";
          lastName = data['lastName'] ?? "";
          email = data['email'] ?? "";
          phone = data['phone'] ?? "";
          imageUrl = data['image'] ?? "";
          isLoading = false;
        });
      }
    }
  }

  void onEdit(
    String newName,
    String newEmail,
    String newPhone,
    String? newImageUrl,
  ) async {
    setState(() {
      final parts = newName.split(' ');
      firstName = parts.isNotEmpty ? parts[0] : "";
      lastName = parts.length > 1 ? parts.sublist(1).join(' ') : "";
      email = newEmail;
      phone = newPhone;
      if (newImageUrl != null) imageUrl = newImageUrl;
    });

    // تحديث Firestore
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      await FirebaseFirestore.instance.collection('Users').doc(uid).update({
        'firstName': firstName,
        'lastName': lastName,
        'email': email,
        'phone': phone,
        if (newImageUrl != null) 'image': newImageUrl,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final localeProvider = Provider.of<LocaleProvider>(context);

    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.profile),
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        toolbarHeight: 65, // زيادة الارتفاع "تخلي المحتوى ينزل"
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProfilePicSetting(
              name: "$firstName $lastName",
              email: email,
              phone: phone,
              imageUrl: imageUrl,
              onEdit: onEdit,
            ),
            const SizedBox(height: 25),
            const PaymentPage(),
            const SizedBox(height: 15),
            Adress(
              currentAddress: userAddress, // متغير موجود في state
              onUpdate: (newAddress) {
                setState(() {
                  userAddress = newAddress;
                });
              },
            ),

            const SizedBox(height: 15),
            const MyFavoritesTile(),
            const SizedBox(height: 15),
            const MyOrdersTile(),
            const SizedBox(height: 15),
            // ** زر تغيير اللغة **
            ListTile(
              tileColor: AppColors.secondBackground,
              leading: const Icon(Icons.language),
              title: Text(AppLocalizations.of(context)!.language),
              subtitle: Text(
                localeProvider.locale.languageCode == 'en'
                    ? 'English'
                    : 'العربية',
              ),
              onTap: () {
                localeProvider.toggleLocale(); // أو setLocale('ar'/'en')
              },
            ),

            const SizedBox(height: 15),
            const LogoutPage(),
          ],
        ),
      ),
    );
  }
}
