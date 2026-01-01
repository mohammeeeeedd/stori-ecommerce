import 'package:flutter/widgets.dart';
import 'package:flutter_ecommerce/domain/order/entity/order_entity.dart';
import 'package:flutter_ecommerce/presentation/checkout/widgets/shipping_item.dart';
import 'package:provider/provider.dart';

class ShippingSection extends StatefulWidget {
  const ShippingSection({super.key});

  @override
  State<ShippingSection> createState() => _ShippingSectionState();
}

class _ShippingSectionState extends State<ShippingSection>
    with AutomaticKeepAliveClientMixin {
  int iSselected = -1;
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Column(
      children: [
        SizedBox(height: 20),
        ShippingItem(
          onTap: () {
            iSselected = 0;
            setState(() {});
            context.read<OrderEntity>().payWithCash = true;
          },
          isselected: iSselected == 0,
          title: "Cash on Delivery",
          supTitle: "Pick up from store",
          price:
              "\$${context.read<OrderEntity>().cartitem.fold(0.0, (sum, item) => sum + item.totalprice) + 30}",
        ),
        SizedBox(height: 13),
        ShippingItem(
          onTap: () {
            iSselected = 1;
            setState(() {});
            context.read<OrderEntity>().payWithCash = false;
          },
          isselected: iSselected == 1,
          title: "Online payment",
          supTitle: "Please select a payment method",
          price:
              "\$${context.read<OrderEntity>().cartitem.fold(0.0, (sum, item) => sum + item.totalprice) + 8}",
        ),
      ],
    );
  }

  @override
  bool get wantKeepAlive => true;
}
