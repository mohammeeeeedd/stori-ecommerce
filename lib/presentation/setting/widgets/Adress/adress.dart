import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart'; // هنعمل الصفحة دي بعد شوية
import 'package:flutter_ecommerce/l10n/app_localizations.dart';
import 'package:flutter_ecommerce/presentation/setting/widgets/Adress/edit_adress_page.dart';

class Adress extends StatelessWidget {
  final String? currentAddress; // العنوان الحالي لو موجود
  final Function(String) onUpdate; // فانكشن لتحديث العنوان في MySettingPage

  const Adress({super.key, this.currentAddress, required this.onUpdate});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final newAddress = await Navigator.push<String>(
          context,
          MaterialPageRoute(
            builder: (_) => EditAddressPage(address: currentAddress),
          ),
        );

        if (newAddress != null && newAddress.isNotEmpty) {
          onUpdate(newAddress); // تحديث الـ state في MySettingPage
        }
      },
      child: Container(
        height: 70,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.secondBackground,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              AppLocalizations.of(context)!.adress,
              style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
            ),
            const Icon(Icons.arrow_forward_rounded),
          ],
        ),
      ),
    );
  }
}
