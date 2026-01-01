import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/bloc/categories/categories_display_cubit.dart';
import 'package:flutter_ecommerce/common/bloc/categories/categories_display_states.dart';
import 'package:flutter_ecommerce/common/helper/navegator/app_navigator.dart';
import 'package:flutter_ecommerce/domain/category/Entity/category_entity.dart';
import 'package:flutter_ecommerce/presentation/allcategorie/all_categories.dart';
import 'package:skeletonizer/skeletonizer.dart';

class Categories extends StatelessWidget {
  const Categories({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CategoriesDisplayCubit()..getCategories(),
      child: BlocBuilder<CategoriesDisplayCubit, CategoriesDisplayStates>(
        builder: (context, state) {
          final isLoading = state is CategoriesLoadingState;
          return Skeletonizer(
            enabled: isLoading,
            child: Column(
              children: [
                _seaAll(context),
                const SizedBox(height: 8),
                _categories(
                  isLoading
                      ? List.generate(
                        6,
                        (_) => CategoryEntity(
                          title: 'Category',
                          categoryId: 'skeleton',
                          image: 'https://via.placeholder.com/150',
                        ),
                      )
                      : (state is CategoriesLoadedState
                          ? state.categories
                          : []),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _seaAll(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Categories',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          GestureDetector(
            onTap: () {
              AppNavigator.push(context, const AllCategoriesPage());
            },
            child: const Text(
              'See All',
              style: TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _categories(List<CategoryEntity> categories) {
    return SizedBox(
      height: 120,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemBuilder: (context, index) {
          final category = categories[index];

          return Column(
            children: [
              CachedNetworkImage(
                imageUrl: category.image,
                imageBuilder:
                    (context, imageProvider) => Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        image: DecorationImage(
                          image: imageProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                errorWidget:
                    (context, url, error) => Container(
                      height: 60,
                      width: 60,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey,
                      ),
                      child: const Icon(Icons.error, color: Colors.red),
                    ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: 60,
                child: Text(
                  category.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    overflow: TextOverflow.ellipsis,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          );
        },
        separatorBuilder: (context, index) => const SizedBox(width: 15),
        itemCount: categories.length,
      ),
    );
  }
}
