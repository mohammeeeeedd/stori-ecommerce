import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/widgets/button/basic_app_button.dart';
import 'package:flutter_ecommerce/data/order/models/order_registeration_req.dart';
import 'package:flutter_ecommerce/data/order/models/shipping_address_model.dart';
import 'package:flutter_ecommerce/domain/order/entity/cart_item_entity.dart';
import 'package:flutter_ecommerce/domain/order/entity/order_entity.dart';
import 'package:flutter_ecommerce/domain/order/entity/product_order_entity.dart';
import 'package:flutter_ecommerce/domain/order/entity/shipping_address_entity.dart';
import 'package:flutter_ecommerce/presentation/checkout/bloc/addordercubit.dart';
import 'package:flutter_ecommerce/presentation/checkout/pages/ordered_plced.dart';
import 'package:flutter_ecommerce/presentation/checkout/stripePayment/payment_manager.dart';
import 'package:flutter_ecommerce/presentation/checkout/widgets/checkout_steps.dart';
import 'package:flutter_ecommerce/presentation/checkout/widgets/checkout_steps_page_view.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:provider/provider.dart';

class CheckoutViewBody extends StatefulWidget {
  const CheckoutViewBody({super.key});

  @override
  State<CheckoutViewBody> createState() => _CheckoutViewBodyState();
}

class _CheckoutViewBodyState extends State<CheckoutViewBody> {
  late PageController controller;
  ValueNotifier<AutovalidateMode> valueNotifier = ValueNotifier(
    AutovalidateMode.disabled,
  );

  @override
  void initState() {
    super.initState();
    controller = PageController(initialPage: 0);

    controller.addListener(() {
      if (controller.page != null) {
        setState(() {
          currentPageIndex = controller.page!.toInt();
        });
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    valueNotifier.dispose();
    super.dispose();
  }

  int currentPageIndex = 0;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          CheckoutSteps(
            onTap: (index) {
              if (currentPageIndex == 0) {
                controller.animateToPage(
                  index,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeIn,
                );
              } else if (index == 1) {
                var orderEntity = context.read<OrderEntity>();
                if (orderEntity.payWithCash != null) {
                  controller.animateToPage(
                    index,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeIn,
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please select a payment method"),
                    ),
                  );
                }
              } else {
                handleAddressValidation();
              }
            },
            pageController: controller,
            currentPageIndex: currentPageIndex,
          ),

          Expanded(
            child: CheckoutStepsPageView(
              autovalidateMode: valueNotifier,
              formKey: formKey,
              controller: controller,
            ),
          ),

          BasicAppButton(
            onPressed: () {
              if (currentPageIndex == 0) {
                _handleShippingSectionValidation(context);
              } else if (currentPageIndex == 1) {
                handleAddressValidation();
              } else {
                _handleNextButton(context);
              }
            },
            title: getNextButtonText(currentPageIndex),
          ),
          SizedBox(height: 32),
        ],
      ),
    );
  }

  void _handleShippingSectionValidation(BuildContext context) {
    if (context.read<OrderEntity>().payWithCash != null) {
      controller.animateToPage(
        currentPageIndex + 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.bounceIn,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select a payment method")),
      );
    }
  }

  // ============================
  //   زرار Next / Pay
  // ============================

  void _handleNextButton(BuildContext context) {
    if (currentPageIndex == 0) {
      // Page 0 → Shipping → Next
      controller.animateToPage(
        1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else if (currentPageIndex == 1) {
      // Page 1 → Address → Validation
      handleAddressValidation();
    } else if (currentPageIndex == 2) {
      // Page 2 → Review → Open Payment BottomSheet
      _openPaymentBottomSheet(context);
    }
  }

  // ============================
  //   Validation of Address
  // ============================

  void handleAddressValidation() {
    if (formKey.currentState!.validate()) {
      formKey.currentState!.save();

      controller.animateToPage(
        2,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      valueNotifier.value = AutovalidateMode.always;
    }
  }

  // ============================
  //   Payment Bottom Sheet
  // ============================

  void _openPaymentBottomSheet(BuildContext context) async {
    try {
      final order = context.read<OrderEntity>();

      // 1️⃣ حساب السعر الإجمالي
      double totalPrice = order.cartitem.fold(
        0.0,
        (sum, item) => sum + (item.productPrice * item.productQuantity),
      );

      if (totalPrice <= 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("❌ المبلغ غير صالح للدفع")),
        );
        return;
      }

      int amountInCents = (totalPrice * 100).toInt();
      print("Amount in cents: $amountInCents");

      // 2️⃣ جلب clientSecret من Stripe
      String clientSecret = await PaymentManager.getClientSecret(
        amountInCents.toString(),
        'usd',
      );

      // 3️⃣ تهيئة وفتح PaymentSheet
      await PaymentManager.initializePaymentSheet(clientSecret);
      await Stripe.instance.presentPaymentSheet();

      print("✅ Payment succeeded!");

      // 4️⃣ تجهيز OrderRegisterationReq
      final orderReq = OrderRegisterationReq(
        code: DateTime.now().millisecondsSinceEpoch.toString(),
        products: cartToProductOrder(order.cartitem),
        shippingAddress: convertAddress(order.shippingAddress!),
        createdDate: DateTime.now().toIso8601String(),
        itemcount: order.cartitem.length,
        totalprice: totalPrice,
        paymentmethod: 'stripe',
      );

      // 5️⃣ تسجيل الأوردر داخل Users/{uid}/Orders
      final addOrderCubit = context.read<AddOrderCubit>();
      await addOrderCubit.addOrder(order: orderReq);

      // 6️⃣ حذف عناصر الكارت بعد تسجيل الأوردر

      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await clearUserCart(user.uid);
      }

      // 7️⃣ إعلام المستخدم
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("✅ تم الدفع وحفظ الطلب بنجاح")),
      );
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const OrderedPlced()),
        (route) => false,
      );
    } catch (e) {
      print("❌ Payment or order registration failed: $e");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("❌ فشل الدفع أو التسجيل: $e")));
    }
  }

  // تحويل CartItemEntity إلى ProductOrderEntity
  List<ProductOrderEntity> cartToProductOrder(List<CartItemEntity> cart) {
    return cart.map((e) {
      return ProductOrderEntity(
        id: e.id,
        productId: e.productId,
        productImage: e.productImage,
        productTitle: e.productTitle,
        productPrice: e.productPrice,
        productSize: e.productSize,
        productColor: e.productColor,
        productQuantity: e.productQuantity,
        totalprice: e.totalprice,
        createdDate: e.createdDate,
      );
    }).toList();
  }

  // تحويل ShippingAddressEntity إلى ShippingAddressModel
  ShippingAddressModel convertAddress(ShippingAddressEntity address) {
    return ShippingAddressModel(
      name: address.name,
      phone: address.phone,
      address: address.address,
      floor: address.floor,
      city: address.city,
      email: address.email,
    );
  }

  Future<void> clearUserCart(String userId) async {
    final cartCollection = FirebaseFirestore.instance
        .collection('Users')
        .doc(userId)
        .collection('Cart');

    final cartItems = await cartCollection.get();

    // حذف كل العناصر بس، مش الـ collection نفسها
    for (var doc in cartItems.docs) {
      await doc.reference.delete();
    }
  }

  String getNextButtonText(int currentPageIndex) {
    switch (currentPageIndex) {
      case 0:
      case 1:
        return 'Next';
      case 2:
        return 'Pay';
      default:
        return 'Next';
    }
  }
}
