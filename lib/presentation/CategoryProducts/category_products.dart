import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/bloc/product/product_display_cubit.dart';
import 'package:flutter_ecommerce/common/bloc/product/product_display_states.dart';
import 'package:flutter_ecommerce/common/widgets/appbar/app_bar.dart';
import 'package:flutter_ecommerce/common/widgets/product/product_card.dart';
import 'package:flutter_ecommerce/domain/category/Entity/category_entity.dart';
import 'package:flutter_ecommerce/domain/product/Entities/product_enttity.dart';
import 'package:flutter_ecommerce/domain/product/usecases/product_by_categoryid_usecase.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class CategoryProducts extends StatelessWidget {
  final CategoryEntity categoryEntity;
  const CategoryProducts({super.key, required this.categoryEntity});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(),
      body: BlocProvider(
        create:
            (context) =>
                ProductDisplayCubit(useCase: sl<ProductByCategoryidUsecase>())
                  ..displayproducts(params: categoryEntity.categoryId),
        child: BlocBuilder<ProductDisplayCubit, ProductDisplayStates>(
          builder: (context, state) {
            if (state is ProductDisplayLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is ProductDisplayLoaded) {
              return Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    _text(state.products),
                    SizedBox(height: 20),
                    _products(context, state.products),
                  ],
                ),
              );
            }
            return Container();
          },
        ),
      ),
    );
  }

  Widget _text(List<ProductEnttity> product) {
    return Text(
      ' ${categoryEntity.title} (${product.length})',
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
    );
  }

  Widget _products(BuildContext context, List<ProductEnttity> product) {
    return Expanded(
      child: GridView.builder(
        itemCount: product.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 0.6,
        ),
        itemBuilder: (context, index) {
          return Productcard(product: product[index]);
        },
      ),
    );
  }
}
