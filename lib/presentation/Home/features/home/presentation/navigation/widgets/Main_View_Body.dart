import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/presentation/Home/features/home/presentation/pages/home.dart';
import 'package:flutter_ecommerce/presentation/allcategorie/all_categories.dart';
import 'package:flutter_ecommerce/presentation/setting/pages/my_favorites.dart';
import 'package:flutter_ecommerce/presentation/setting/pages/setting.dart';

class MainViewBody extends StatelessWidget {
  const MainViewBody({super.key, required this.currentViewIndex});

  final int currentViewIndex;

  @override
  Widget build(BuildContext context) {
    return IndexedStack(
      index: currentViewIndex,
      children: const [
        HomePage(),
        AllCategoriesPage(),
        MyFavoritespage(),
        MySettingPage(),
      ],
    );
  }
}
