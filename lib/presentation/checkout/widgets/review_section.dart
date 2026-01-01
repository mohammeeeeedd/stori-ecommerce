import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/domain/order/entity/order_entity.dart';
import 'package:flutter_ecommerce/presentation/checkout/widgets/review_item.dart';
import 'package:flutter_ecommerce/presentation/checkout/widgets/shipping_address_widget.dart';
import 'package:provider/provider.dart';

class ReviewSection extends StatelessWidget {
  const ReviewSection({super.key, required this.pageController});
  final PageController pageController;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 20),
          ReviewItem(
            title: "Summary of Order",
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      "SubTotal : ",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Spacer(),
                    Text(
                      "\$${context.read<OrderEntity>().cartitem.fold(0.0, (sum, item) => sum + item.totalprice)}",
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      "Delivery : ",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Spacer(),
                    Text(
                      "\$30",
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 9),
                Divider(thickness: .5, color: Colors.grey.shade300),
                SizedBox(height: 9),
                Row(
                  children: [
                    Text(
                      "Total : ",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Spacer(),
                    Text(
                      "\$${context.read<OrderEntity>().cartitem.fold(0.0, (sum, item) => sum + item.totalprice) + 30}",
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                ShippingAddressWidget(pageController: pageController),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
