import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/domain/order/entity/order_entity.dart';
import 'package:flutter_ecommerce/presentation/checkout/widgets/review_item.dart';

class ShippingAddressWidget extends StatelessWidget {
  const ShippingAddressWidget({super.key, required this.pageController});
  final PageController pageController;
  @override
  Widget build(BuildContext context) {
    log(context.read<OrderEntity>().toString());
    return ReviewItem(
      title: 'Shipping Address',
      child: Row(
        children: [
          Icon(Icons.location_on, color: const Color(0xFF949D9E), size: 22),
          const SizedBox(width: 8),
          Text(
            ' ${context.read<OrderEntity>().shippingAddress}',
            textAlign: TextAlign.right,
            style: TextStyle(
              color: const Color(0xFF949D9E),
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () {
              pageController.animateToPage(
                1,
                duration: const Duration(milliseconds: 300),
                curve: Curves.bounceIn,
              );
            },
            child: SizedBox(
              child: Row(
                children: [
                  Icon(Icons.edit, color: const Color(0xFF949D9E), size: 15),
                  SizedBox(width: 4),
                  Text(
                    'Edit',
                    style: TextStyle(
                      color: const Color(0xFF949D9E),
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
