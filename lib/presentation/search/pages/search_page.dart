import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/bloc/product/product_display_cubit.dart';
import 'package:flutter_ecommerce/common/bloc/product/product_display_states.dart';
import 'package:flutter_ecommerce/common/widgets/appbar/app_bar.dart';
import 'package:flutter_ecommerce/common/widgets/product/product_card.dart';
import 'package:flutter_ecommerce/core/configs/assets/app_vectors.dart';
import 'package:flutter_ecommerce/domain/product/Entities/product_enttity.dart';
import 'package:flutter_ecommerce/domain/product/usecases/search_product.dart';
import 'package:flutter_ecommerce/presentation/search/widgets/search_field.dart';
import 'package:flutter_ecommerce/service_locator.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) => ProductDisplayCubit(useCase: sl<SearchProductUsecase>()),
      child: Scaffold(
        appBar: BasicAppbar(height: 80, title: SearchFieldform()),

        body: BlocBuilder<ProductDisplayCubit, ProductDisplayStates>(
          builder: (context, state) {
            if (state is ProductDisplayLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is ProductDisplayLoaded) {
              return state.products.isEmpty
                  ? _notfound()
                  : _products(state.products);
            }
            return Container();
          },
        ),
      ),
    );
  }

  Widget _notfound() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(AppVectors.notFound, height: 100),
            const SizedBox(height: 20),
            Text(
              "Sorry, we couldn't find any matching result for your Search.",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  Widget _products(List<ProductEnttity> products) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.6,
      ),
      itemBuilder: (context, index) {
        return Productcard(product: products[index]);
      },
      itemCount: products.length,
    );
  }
}
