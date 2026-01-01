// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/helper/cart/calc_subtotal.dart';
import 'package:flutter_ecommerce/common/helper/navegator/app_navigator.dart';
import 'package:flutter_ecommerce/common/widgets/button/basic_app_button.dart';
import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart';
import 'package:flutter_ecommerce/domain/order/entity/cart_item_entity.dart';
import 'package:flutter_ecommerce/domain/order/entity/product_order_entity.dart';
import 'package:flutter_ecommerce/presentation/checkout/bloc/addordercubit.dart';
import 'package:flutter_ecommerce/presentation/checkout/pages/checkout_page.dart';

class Checkout extends StatelessWidget {
  final List<ProductOrderEntity> products;
  const Checkout({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Container(
        padding: const EdgeInsets.all(16),
        height: MediaQuery.of(context).size.height / 3.5,
        decoration: BoxDecoration(color: AppColors.background),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "SubTotal",
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
                Text(
                  "\$${Carthelper.calculatesubtotal(products)}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Shipping Coast:",
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
                Text(
                  "\$${8}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Tax:",
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
                Text(
                  "\$${0.00}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total:",
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
                Text(
                  "\$${Carthelper.calculatesubtotal(products) + 8}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            BasicAppButton(
              onPressed: () {
                if (products.isNotEmpty) {
                  // 🔹 تحويل ProductOrderEntity → CartItemEntity
                  List<CartItemEntity> cartItems =
                      products
                          .map(
                            (p) => CartItemEntity(
                              id: p.id,
                              productId: p.productId,
                              productImage: p.productImage,
                              productTitle: p.productTitle,
                              productPrice: p.productPrice,
                              productSize: p.productSize,
                              productColor: p.productColor,
                              productQuantity: p.productQuantity,
                              totalprice: p.totalprice,
                              createdDate: p.createdDate,
                            ),
                          )
                          .toList();

                  print("🛒 Converted products to cartItems: $cartItems");

                  // 🔹 فتح صفحة الدفع داخل BlocProvider علشان AddOrderCubit يشتغل
                  AppNavigator.push(
                    context,
                    BlocProvider(
                      create: (_) => AddOrderCubit(),
                      child: CheckoutView(cartItems: cartItems),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Your cart is empty")),
                  );
                }
              },
              title: "Pay ${Carthelper.calculatesubtotal(products) + 8}",
            ),
          ],
        ),
      ),
    );
  }
}
