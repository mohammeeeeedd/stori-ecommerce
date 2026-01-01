import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/bloc/botton/bloc_cubit.dart';
import 'package:flutter_ecommerce/common/bloc/botton/bloc_state.dart';
import 'package:flutter_ecommerce/common/helper/navegator/app_navigator.dart';
import 'package:flutter_ecommerce/common/widgets/button/basic_reactive_bottom.dart';
import 'package:flutter_ecommerce/data/order/models/add_to_cart_req.dart';
import 'package:flutter_ecommerce/domain/order/usecases/order_usecase.dart';
import 'package:flutter_ecommerce/domain/product/Entities/product_enttity.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/bloc/product_color_selection.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/bloc/product_quantity_cubit.dart';
import 'package:flutter_ecommerce/presentation/ProductDetails/bloc/product_size_selection.dart';
import 'package:flutter_ecommerce/presentation/cart/pages/cart.dart';

class AddToBagpage extends StatelessWidget {
  final ProductEnttity productEntity;
  const AddToBagpage({super.key, required this.productEntity});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
      child: SizedBox(
        height: 60,

        child: BlocBuilder<ProductQuantityCubit, int>(
          builder: (context, quantity) {
            final num baseprice =
                productEntity.discountedPrice != 0
                    ? productEntity.discountedPrice
                    : productEntity.price;
            final totalPrice = baseprice * quantity;

            return BlocListener<ButtonCubit, ButtonState>(
              listener: (context, state) {
                if (state is ButtonErrorState) {
                  var snackBar = SnackBar(
                    content: Text(state.message),
                    behavior: SnackBarBehavior.floating,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                }
                if (state is ButtonLoadedState) {
                  AppNavigator.push(context, CartPage());
                }
              },
              child: BasicReactiveBottom(
                onPressed: () {
                  context.read<ButtonCubit>().execute(
                    useCase: AddToCartUsecase(),
                    params: AddToCartReq(
                      productId: productEntity.productId,
                      productImage: productEntity.image[0],
                      productTitle: productEntity.title,
                      productPrice:
                          (productEntity.discountedPrice != 0
                                  ? productEntity.discountedPrice
                                  : productEntity.price)
                              .toDouble(),
                      productSize:
                          productEntity.sizes[context
                              .read<ProductSizeSelectionCubit>()
                              .state],
                      productColor:
                          productEntity
                              .colors[context
                                  .read<ProductColorSelectionCubit>()
                                  .state]
                              .title,
                      productQuantity:
                          context.read<ProductQuantityCubit>().state,
                      totalprice:
                          baseprice.toDouble() *
                          context.read<ProductQuantityCubit>().state,
                      createdDate: DateTime.now().toString(),
                    ),
                  );
                },

                content: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$${totalPrice.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "Add to Bag",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
