import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/common/helper/navegator/app_navigator.dart';
import 'package:flutter_ecommerce/common/widgets/appbar/app_bar.dart';
import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart';
import 'package:flutter_ecommerce/domain/order/entity/order_entity.dart';
import 'package:flutter_ecommerce/presentation/setting/pages/order_items.dart';

class OrderDetaildPage extends StatelessWidget {
  final OrderEntity order;
  const OrderDetaildPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(title: Text('Order #${order.code}')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _status(),
              SizedBox(height: 50),
              _items(context),
              SizedBox(height: 30),
              _shipping(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _status() {
    // الخطوات الثابتة للأوردر
    final List<String> orderSteps = [
      "placed",
      "accepted",
      "shipped",
      "delivered",
      "cancelled",
    ];

    // دالة تحدد إذا الخطوة تمت
    bool isDone(String step) {
      if (order.orderStatus == null) return false;

      // ترتيب الحالات المنطقية
      final Map<String, int> statusOrder = {
        "placed": 0,
        "accepted": 1,
        "shipped": 2,
        "delivered": 3,
        "cancelled": 4,
      };

      final currentIndex = statusOrder[order.orderStatus!.toLowerCase()] ?? -1;
      final stepIndex = statusOrder[step.toLowerCase()] ?? -1;

      return stepIndex <= currentIndex;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children:
          orderSteps.map((step) {
            final done = isDone(step);
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: done ? AppColors.primary : Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: done ? AppColors.primary : Colors.grey,
                      ),
                    ),
                    child:
                        done
                            ? const Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 18,
                            )
                            : Container(),
                  ),
                  const SizedBox(width: 15),
                  Text(
                    step[0].toUpperCase() + step.substring(1), // Capitalize
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: done ? Colors.white : Colors.grey,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
    );
  }

  Widget _items(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Order Items',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 15),
        GestureDetector(
          onTap: () {
            AppNavigator.push(
              context,
              OrderItemsPage(products: order.products!),
            );
          },
          child: Container(
            height: 70,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.secondBackground,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.receipt_rounded),
                    const SizedBox(width: 15),
                    Text(
                      '${order.products!.length} items',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                const Text(
                  'view All',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _shipping() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Shipping Address',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 15),
        Container(
          height: 70,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppColors.secondBackground,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  overflow: TextOverflow.ellipsis,
                  order.shippingAddress.toString(),
                  style: TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
                ),
                const Text(
                  'view All',
                  style: TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
