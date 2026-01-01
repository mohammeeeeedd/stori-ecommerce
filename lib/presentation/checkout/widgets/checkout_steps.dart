import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/domain/order/entity/order_entity.dart';
import 'package:flutter_ecommerce/presentation/checkout/widgets/step_item.dart';
import 'package:provider/provider.dart';

class CheckoutSteps extends StatelessWidget {
  const CheckoutSteps({
    super.key,
    required this.currentPageIndex,
    required this.pageController,
    required this.onTap,
  });
  final int currentPageIndex;
  final PageController pageController;
  final ValueChanged<int> onTap;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(steps().length, (index) {
        return Expanded(
          child: GestureDetector(
            onTap: () {
              onTap(index);
              final order = context.read<OrderEntity>();
              if (order.payWithCash != null) {
                pageController.animateToPage(
                  index,
                  duration: Duration(milliseconds: 300),
                  curve: Curves.bounceIn,
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    behavior: SnackBarBehavior.floating,
                    content: Text("Please select a payment method first"),
                    duration: Duration(seconds: 1),
                  ),
                );
              }
            },
            child: StepItem(
              text: steps()[index],
              index: (index + 1).toString(),
              isActive: index <= currentPageIndex,
            ),
          ),
        );
      }),
    );
  }
}

List<String> steps() {
  return ['Shipping', 'Address', 'Review'];
}
