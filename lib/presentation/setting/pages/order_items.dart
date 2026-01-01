import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/common/widgets/appbar/app_bar.dart';
import 'package:flutter_ecommerce/domain/order/entity/product_order_entity.dart';
import 'package:flutter_ecommerce/presentation/setting/widgets/product_ordered_item_card.dart';

class OrderItemsPage extends StatelessWidget {
  final List<ProductOrderEntity> products;
  const OrderItemsPage({required this.products, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BasicAppbar(title: Text('Order Items')),
      body: _products(),
    );
  }

  Widget _products() {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemBuilder: (context, index) {
        return OrderItemCard(productOrderedEntity: products[index]);
      },
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemCount: products.length,
    );
  }
}
