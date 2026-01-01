import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/bloc/categories/categories_display_cubit.dart';
import 'package:flutter_ecommerce/common/bloc/categories/categories_display_states.dart';
import 'package:flutter_ecommerce/common/helper/navegator/app_navigator.dart';
import 'package:flutter_ecommerce/common/widgets/appbar/app_bar.dart';
import 'package:flutter_ecommerce/core/configs/assets/app_images.dart';
import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart';
import 'package:flutter_ecommerce/presentation/CategoryProducts/category_products.dart';

class AllCategoriesPage extends StatelessWidget {
  const AllCategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(),
      body: BlocProvider(
        create: (context) => CategoriesDisplayCubit()..getCategories(),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              _text(),
              const SizedBox(height: 20),
              _categories(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _text() {
    return Text(
      "Shop By Categories",
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
    );
  }

  Widget _categories() {
    return BlocBuilder<CategoriesDisplayCubit, CategoriesDisplayStates>(
      builder: (context, state) {
        if (state is CategoriesLoadingState) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is CategoriesLoadedState) {
          return Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    AppNavigator.push(
                      context,
                      CategoryProducts(categoryEntity: state.categories[index]),
                    );
                  },
                  child: Container(
                    height: 70,
                    decoration: BoxDecoration(
                      color:
                          Theme.of(context).brightness == Brightness.light
                              ? Colors
                                  .grey
                                  .shade100 // يظهر على خلفية بيضاء
                              : AppColors
                                  .secondBackground, // يظهر على Dark Theme
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(shape: BoxShape.circle),
                            child: ClipOval(
                              child:
                                  state.categories[index].image.isEmpty
                                      ? Image.asset(
                                        AppImages.profile,
                                        fit: BoxFit.cover,
                                      )
                                      : CachedNetworkImage(
                                        imageUrl: state.categories[index].image,
                                        fit: BoxFit.cover,
                                        placeholder:
                                            (context, url) => const Center(
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                              ),
                                            ),
                                        errorWidget:
                                            (context, url, error) =>
                                                Image.asset(
                                                  AppImages.profile,
                                                  fit: BoxFit.cover,
                                                ),
                                      ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            state.categories[index].title,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) => SizedBox(height: 15),
              itemCount: state.categories.length,
            ),
          );
        }
        return Container();
      },
    );
  }
}
