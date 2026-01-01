import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/widgets/product/product_card.dart';
import 'package:flutter_ecommerce/domain/product/Entities/product_enttity.dart';
import 'package:flutter_ecommerce/common/bloc/product/product_display_cubit.dart';
import 'package:flutter_ecommerce/common/bloc/product/product_display_states.dart';
import 'package:flutter_ecommerce/domain/product/usecases/top_selling_usecase.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class TopSelling extends StatelessWidget {
  const TopSelling({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) =>
              ProductDisplayCubit(useCase: sl<TopSellingUsecase>())
                ..displayproducts(),
      child: BlocBuilder<ProductDisplayCubit, ProductDisplayStates>(
        builder: (context, state) {
          if (state is ProductDisplayLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is ProductDisplayLoaded) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _topsellingtext(),
                SizedBox(height: 8),
                _products(state.products),
              ],
            );
          }
          return Container();
        },
      ),
    );
  }

  Widget _topsellingtext() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        'Top Selling',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }

  Widget _products(List<ProductEnttity> products) {
    return SizedBox(
      height: 300,
      child: ListView.separated(
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Productcard(product: products[index]);
        },
        separatorBuilder: (context, index) => const SizedBox(width: 10),
      ),
    );
  }
}
