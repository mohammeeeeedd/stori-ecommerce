import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/data/order/models/order_registeration_req.dart';
import 'package:flutter_ecommerce/data/order/models/shipping_address_model.dart';
import 'package:flutter_ecommerce/domain/order/entity/cart_item_entity.dart';
import 'package:flutter_ecommerce/domain/order/entity/order_entity.dart';
import 'package:flutter_ecommerce/presentation/checkout/bloc/addordercubit.dart';
import 'package:flutter_ecommerce/presentation/checkout/bloc/addorderstates.dart';
import 'package:flutter_ecommerce/presentation/checkout/stripePayment/payment_manager.dart';
import 'package:provider/provider.dart';

class PaymentPage extends StatelessWidget {
  final List<CartItemEntity> cartItems;
  const PaymentPage({super.key, required this.cartItems});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OrderEntity(cartitem: cartItems),
      child: BlocListener<AddOrderCubit, AddOrderState>(
        listener: (context, state) {
          if (state is AddOrderSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("✅ تم الدفع وحفظ الطلب بنجاح")),
            );
            Navigator.of(context).popUntil((route) => route.isFirst);
          } else if (state is AddOrderFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("❌ فشل إضافة الطلب: ${state.message}")),
            );
          }
        },
        child: Scaffold(
          appBar: AppBar(title: const Text("Stripe Payment")),
          body: Center(
            child: Builder(
              builder: (ctx) {
                final order = Provider.of<OrderEntity>(ctx, listen: false);

                return ElevatedButton(
                  onPressed: () async {
                    try {
                      int amountInCents =
                          ((order.totalprice ?? 0) * 100).toInt();
                      await PaymentManager.makePayment(amountInCents, 'usd');

                      final orderReq = OrderRegisterationReq(
                        code:
                            order.code ??
                            DateTime.now().millisecondsSinceEpoch.toString(),
                        products: order.products ?? [],
                        shippingAddress: ShippingAddressModel.fromEntity(
                          order.shippingAddress!,
                        ),
                        createdDate:
                            order.createdDate ?? DateTime.now().toString(),
                        itemcount: order.itemcount ?? order.cartitem.length,
                        totalprice: order.totalprice ?? 0.0,
                        paymentmethod: "stripe",
                      );

                      context.read<AddOrderCubit>().addOrder(order: orderReq);
                      order.setPayment(method: "stripe", isPaid: true);
                    } catch (e) {
                      ScaffoldMessenger.of(ctx).showSnackBar(
                        SnackBar(content: Text("❌ فشل الدفع: $e")),
                      );
                    }
                  },
                  child: const Text("ادفع الآن"),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
