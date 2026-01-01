import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/common/widgets/appbar/app_bar.dart';
import 'package:flutter_ecommerce/domain/order/entity/cart_item_entity.dart';
import 'package:flutter_ecommerce/domain/order/entity/order_entity.dart';
import 'package:flutter_ecommerce/presentation/checkout/widgets/checkout_view_body.dart';
import 'package:provider/provider.dart';

class CheckoutView extends StatelessWidget {
  const CheckoutView({super.key, required this.cartItems});
  final List<CartItemEntity> cartItems;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(title: const Text('Shipped')),
      body: ChangeNotifierProvider.value(
        value: OrderEntity(cartitem: cartItems),
        child: CheckoutViewBody(),
      ),
    );
  }
}
