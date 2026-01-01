import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/presentation/Home/features/home/presentation/widgets/categories.dart';
import 'package:flutter_ecommerce/presentation/Home/features/home/presentation/widgets/header.dart';

import 'package:flutter_ecommerce/presentation/Home/features/home/presentation/widgets/new_in.dart';
import 'package:flutter_ecommerce/presentation/Home/features/home/presentation/widgets/search_field.dart';
import 'package:flutter_ecommerce/presentation/Home/features/home/presentation/widgets/top_selling.dart';

// هنا تعريف الـ cartCount
class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        // مساحة للبوتوم بار
        child: Column(
          children: [
            Header(),
            const SizedBox(height: 24),
            const SearchField(),
            const SizedBox(height: 24),
            const Categories(),
            const TopSelling(),
            const SizedBox(height: 24),
            const NewIn(),
          ],
        ),
      ),
    );
  }
}
