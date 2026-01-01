import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/core/utils/app_images.dart';
import 'package:flutter_ecommerce/l10n/app_localizations.dart';

class BottomNavigationBarEntity {
  final String activeImage;
  final String inActiveImage;
  final String keyName; // المفتاح اللي هيجيب النص المترجم

  BottomNavigationBarEntity({
    required this.activeImage,
    required this.inActiveImage,
    required this.keyName,
  });
}

// قائمة العناصر
final List<BottomNavigationBarEntity> bottomNavigationBarItems = [
  BottomNavigationBarEntity(
    activeImage: Assets.imagesVuesaxBoldHome,
    inActiveImage: Assets.imagesVuesaxOutlineHome,
    keyName: 'home',
  ),
  BottomNavigationBarEntity(
    activeImage: Assets.imagesVuesaxBoldProducts,
    inActiveImage: Assets.imagesVuesaxOutlineProducts,
    keyName: 'categories',
  ),
  BottomNavigationBarEntity(
    activeImage: Assets.imagesVuesaxBoldShoppingCart,
    inActiveImage: Assets.imagesVuesaxOutlineShoppingCart,
    keyName: 'favorites',
  ),
  BottomNavigationBarEntity(
    activeImage: Assets.imagesVuesaxBoldUser,
    inActiveImage: Assets.imagesVuesaxOutlineUser,
    keyName: 'profile',
  ),
];

class LocalizedBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const LocalizedBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      items:
          bottomNavigationBarItems.map((entity) {
            // ترجمة النص حسب المفتاح
            String label;
            switch (entity.keyName) {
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

            return BottomNavigationBarItem(
              icon: Image.asset(entity.inActiveImage, width: 24, height: 24),
              activeIcon: Image.asset(
                entity.activeImage,
                width: 24,
                height: 24,
              ),
              label: label,
            );
          }).toList(),
    );
  }
}
