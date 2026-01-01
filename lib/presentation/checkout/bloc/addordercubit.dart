import 'package:flutter_ecommerce/data/order/models/shipping_address_model.dart';
import 'package:flutter_ecommerce/domain/order/usecases/order_registeration_usecase.dart';
import 'package:flutter_ecommerce/data/order/models/order_registeration_req.dart';
import 'package:flutter_ecommerce/service_locator.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce/presentation/checkout/bloc/addorderstates.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddOrderCubit extends Cubit<AddOrderState> {
  AddOrderCubit() : super(AddOrderInitial());

  final OrderRegisterationUsecase _usecase = sl<OrderRegisterationUsecase>();

  Future<void> addOrder({required OrderRegisterationReq order}) async {
    emit(AddOrderLoading());

    try {
      final orderReq = OrderRegisterationReq(
        code:
            order.code.isNotEmpty
                ? order.code
                : DateTime.now().millisecondsSinceEpoch.toString(),
        products: order.products, // List<ProductOrderEntity>
        shippingAddress: ShippingAddressModel.fromEntity(order.shippingAddress),
        createdDate:
            order.createdDate.isNotEmpty
                ? order.createdDate
                : DateTime.now().toString(),
        itemcount: order.itemcount,
        totalprice: order.totalprice,
        paymentmethod: order.paymentmethod, // "stripe" أو "cash on delivery"
      );

      Either result = await _usecase.call(params: orderReq);

      result.fold(
        (failure) => emit(AddOrderFailure(failure.toString())),
        (_) => emit(AddOrderSuccess()),
      );
    } catch (e) {
      emit(AddOrderFailure(e.toString()));
    }
  }
}
