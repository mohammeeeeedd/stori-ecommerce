import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/l10n/app_localizations.dart';
import 'package:flutter_ecommerce/presentation/Home/features/home/presentation/navigation/widgets/Active_Item.dart';
import 'package:flutter_ecommerce/presentation/Home/features/home/presentation/navigation/widgets/Bottom_Navigation_Bar_Entity.dart';
import 'package:flutter_ecommerce/presentation/Home/features/home/presentation/navigation/widgets/In_Active_Item.dart';

class NaivgationBarItem extends StatelessWidget {
  const NaivgationBarItem({
    super.key,
    required this.isSelected,
    required this.bottomNavigationBarEntity,
  });

  final bool isSelected;
  final BottomNavigationBarEntity bottomNavigationBarEntity;

  @override
  Widget build(BuildContext context) {
    // ترجمة النص حسب الـ keyName
    String label;
    switch (bottomNavigationBarEntity.keyName) {
      case 'home':
        label = AppLocalizations.of(context)!.home;
        break;
      case 'categories':
        label = AppLocalizations.of(context)!.categories;
        break;
      case 'favorites':
        label = AppLocalizations.of(context)!.favorites;
        break;
      case 'profile':
        label = AppLocalizations.of(context)!.profile;
        break;
      default:
        label = '';
    }

    return isSelected
        ? ActiveItem(
          image: bottomNavigationBarEntity.activeImage,
          text: label, // النص المترجم
        )
        : InActiveItem(image: bottomNavigationBarEntity.inActiveImage);
  }
}
