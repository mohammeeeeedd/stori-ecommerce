// // ignore_for_file: public_member_api_docs, sort_constructors_first
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_ecommerce/common/bloc/botton/bloc_cubit.dart';
// import 'package:flutter_ecommerce/common/bloc/botton/bloc_state.dart';
// import 'package:flutter_ecommerce/common/helper/cart/calc_subtotal.dart';
// import 'package:flutter_ecommerce/common/helper/navegator/app_navigator.dart';
// import 'package:flutter_ecommerce/common/widgets/appbar/app_bar.dart';
// import 'package:flutter_ecommerce/common/widgets/button/basic_reactive_bottom.dart';
// import 'package:flutter_ecommerce/data/order/models/order_registeration_req.dart';
// import 'package:flutter_ecommerce/data/order/models/order_status.dart';
// import 'package:flutter_ecommerce/data/order/models/shipping_address_model.dart';
// import 'package:flutter_ecommerce/domain/order/entity/product_order_entity.dart';
// import 'package:flutter_ecommerce/domain/order/usecases/order_registeration_usecase.dart';
// import 'package:flutter_ecommerce/presentation/cart/pages/ordered_plced.dart';

// class CheckoutPage extends StatelessWidget {
//   final List<ProductOrderEntity> productEntity;
//   CheckoutPage({super.key, required this.productEntity});
//   final TextEditingController _controller = TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: BasicAppbar(title: const Text('Checkout')),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: BlocProvider(
//           create: (context) => ButtonCubit(),
//           child: Builder(
//             builder:
//                 (context) => BlocListener<ButtonCubit, ButtonState>(
//                   listener: (context, state) {
//                     if (state is ErrorState) {
//                       var snackBar = SnackBar(
//                         content: Text(state.message),
//                         behavior: SnackBarBehavior.floating,
//                       );
//                       ScaffoldMessenger.of(context).showSnackBar(snackBar);
//                     } else if (state is LoadedState) {
//                       AppNavigator.pushAndRemove(context, OrderedPlced());
//                     }
//                   },
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       _textfield(context),
//                       BasicReactiveBottom(
//                         onPressed: () {
//                           context.read<ButtonCubit>().execute(
//                             useCase: OrderRegisterationUsecase(),
//                             params: OrderRegisterationReq(
//                               shippingAddress: ShippingAddressModel(
//                                 address: _controller.text,
//                               ),
//                               orderStatus: OrderStatusModel(title: title, done: done, createdDate: createdDate).pending,
//                             )
//                           );
//                         },
//                         content: Container(
//                           padding: EdgeInsets.symmetric(horizontal: 8),
//                           child: Row(
//                             children: [
//                               Text(
//                                 "\$${Carthelper.calculatesubtotal(productEntity) + 8}",
//                                 style: const TextStyle(
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//                                 ),
//                               ),
//                               const Spacer(),
//                               const Text(
//                                 "Place Order",
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _textfield(BuildContext context) {
//     return TextField(
//       controller: _controller,
//       minLines: 2,
//       maxLines: 4,
//       decoration: InputDecoration(
//         border: OutlineInputBorder(),
//         hintText: 'Add Shipping Address',
//       ),
//     );
//   }
// }
