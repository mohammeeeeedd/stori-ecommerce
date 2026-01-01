import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/helper/navegator/app_navigator.dart';
import 'package:flutter_ecommerce/common/widgets/appbar/app_bar.dart';
import 'package:flutter_ecommerce/core/configs/theme/app_colors.dart';
import 'package:flutter_ecommerce/domain/order/entity/order_entity.dart';
import 'package:flutter_ecommerce/presentation/setting/bloc/display_orders_cubit.dart';
import 'package:flutter_ecommerce/presentation/setting/bloc/display_orders_states.dart';
import 'package:flutter_ecommerce/presentation/setting/pages/order_detaild.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(title: const Text('Orders')),
      body: BlocProvider(
        create: (context) => DisplayOrdersCubit()..displayOrders(),
        child: BlocBuilder<DisplayOrdersCubit, DisplayOrdersStates>(
          builder: (context, state) {
            if (state is DisplayOrdersLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is DisplayOrdersLoaded) {
              return _orders(state.orders);
            }
            return Container();
          },
        ),
      ),
    );
  }

  Widget _orders(List<OrderEntity> orders) {
    return ListView.separated(
      shrinkWrap: true,
      padding: const EdgeInsets.all(16),
      itemBuilder:
          (context, index) => GestureDetector(
            onTap: () {
              AppNavigator.push(
                context,
                OrderDetaildPage(order: orders[index]),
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
                      SizedBox(width: 20),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Order  #${orders[index].code}',
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            '${orders[index].products!.length} items',
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(width: 10),
                  const Icon(Icons.arrow_forward_ios_rounded),
                ],
              ),
            ),
          ),
      separatorBuilder: (context, index) => const SizedBox(height: 20),
      itemCount: orders.length,
    );
  }
}
