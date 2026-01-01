import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/core/usecase/usecase.dart';
import 'package:flutter_ecommerce/common/bloc/product/product_display_states.dart';

class ProductDisplayCubit extends Cubit<ProductDisplayStates> {
  ProductDisplayCubit({required this.useCase}) : super(ProductDisplayInitial());
  final UseCase useCase;
  void displayproducts({dynamic params}) async {
    emit(ProductDisplayLoading());
    var returnedData = await useCase.call(params: params);
    returnedData.fold(
      (message) {
        emit(ProductDisplayError());
      },
      (data) {
        emit(ProductDisplayLoaded(products: data));
      },
    );
  }

  void displayinitialproducts() {
    emit(ProductDisplayInitial());
  }
}
