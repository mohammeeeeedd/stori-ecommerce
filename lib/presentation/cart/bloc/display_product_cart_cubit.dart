import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/domain/order/entity/product_order_entity.dart';
import 'package:flutter_ecommerce/domain/order/usecases/product_cart_usecase.dart';
import 'package:flutter_ecommerce/domain/order/usecases/remove_order_usecase.dart';
import 'package:flutter_ecommerce/presentation/cart/bloc/display_product_cart_states.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class DisplayProductCartCubit extends Cubit<DisplayProductCartState> {
  DisplayProductCartCubit() : super(LoadingDisplayProductCartState());

  void displayProductCart() async {
    try {
      var result = await sl<GetProductCartUsecase>().call();

      result.fold(
        (errorMessage) {
          print("❌ Error loading cart: $errorMessage");
          emit(ErrorDisplayProductCartState(errorMessage: errorMessage));
        },
        (data) {
          print("✅ Loaded cart with ${data.length} items");
          emit(LoadedDisplayProductCartState(products: data));
        },
      );
    } catch (e) {
      print("🔥 Exception in displayProductCart: $e");
      emit(ErrorDisplayProductCartState(errorMessage: e.toString()));
    }
  }

  Future<void> removeProductFromCart(ProductOrderEntity product) async {
    emit(LoadingDisplayProductCartState());

    var returnedData = await sl<RemoveOrderUsecase>().call(params: product.id);

    returnedData.fold(
      (errorMessage) {
        print("❌ Error removing product from cart: $errorMessage");
        emit(ErrorDisplayProductCartState(errorMessage: errorMessage));
      },
      (data) {
        displayProductCart();
      },
    );
  }
}
