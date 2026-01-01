import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/bloc/product/product_display_cubit.dart';
import 'package:flutter_ecommerce/common/bloc/product/product_display_states.dart';
import 'package:flutter_ecommerce/common/widgets/appbar/app_bar.dart';
import 'package:flutter_ecommerce/common/widgets/product/product_card.dart';
import 'package:flutter_ecommerce/domain/product/Entities/product_enttity.dart';
import 'package:flutter_ecommerce/domain/product/usecases/get_favorite_product_usecase.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class MyFavoritespage extends StatelessWidget {
  const MyFavoritespage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(title: const Text('My Favorites')),
      body: BlocProvider(
        create:
            (context) =>
                ProductDisplayCubit(useCase: sl<GetFavoriteProductUsecase>())
                  ..displayproducts(),
        child: BlocBuilder<ProductDisplayCubit, ProductDisplayStates>(
          builder: (context, state) {
            if (state is ProductDisplayLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is ProductDisplayLoaded) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 80), // مساحة للبوتوم بار
                child: _products(state.products),
              );
            }
            if (state is ProductDisplayError) {
              return const Center(child: Text('Please try again later'));
            }
            return Container();
          },
        ),
      ),
    );
  }

  Widget _products(List<ProductEnttity> product) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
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
    );
  }
}
