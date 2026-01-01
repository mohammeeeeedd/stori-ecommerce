import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/widgets/appbar/app_bar.dart';
import 'package:flutter_ecommerce/core/configs/assets/app_vectors.dart';
import 'package:flutter_ecommerce/domain/order/entity/product_order_entity.dart';
import 'package:flutter_ecommerce/presentation/cart/bloc/display_product_cart_cubit.dart';
import 'package:flutter_ecommerce/presentation/cart/bloc/display_product_cart_states.dart';
import 'package:flutter_ecommerce/presentation/cart/widgets/product_ordered_cart.dart';
import 'package:flutter_ecommerce/presentation/checkout/pages/checkout.dart';
import 'package:flutter_svg/svg.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(title: const Text('Cart')),
      body: BlocProvider(
        create: (context) => DisplayProductCartCubit()..displayProductCart(),
        child: BlocBuilder<DisplayProductCartCubit, DisplayProductCartState>(
          builder: (context, state) {
            if (state is LoadingDisplayProductCartState) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is LoadedDisplayProductCartState) {
              return state.products.isEmpty
                  ? Center(child: _cartisEmpty())
                  : Stack(
                    children: [
                      _products(state.products),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Checkout(products: state.products),
                      ),
                    ],
                  );
            }
            return Container();
          },
        ),
      ),
    );
  }

  Widget _products(List<ProductOrderEntity> products) {
    return ListView.separated(
      padding: EdgeInsets.all(16),
      itemBuilder:
          (context, index) =>
              ProductOrderedCart(productCartEntity: products[index]),
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemCount: products.length,
    );
  }

  Widget _cartisEmpty() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(AppVectors.cartBag),
        const SizedBox(height: 20),
        Text(
          'Cart is empty',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
