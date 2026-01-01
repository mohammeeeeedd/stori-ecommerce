import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/domain/order/usecases/get_orders_usecase.dart';
import 'package:flutter_ecommerce/presentation/setting/bloc/display_orders_states.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class DisplayOrdersCubit extends Cubit<DisplayOrdersStates> {
  DisplayOrdersCubit() : super(DisplayOrdersLoading());

  void displayOrders() async {
    var returnOrders = await sl<GetOrdersUsecase>().call();
    returnOrders.fold((error) {
      emit(DisplayOrdersError(message: error.toString()));
    }, (orders) => emit(DisplayOrdersLoaded(orders: orders)));
  }
}
