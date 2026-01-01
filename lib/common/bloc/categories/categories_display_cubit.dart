import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/bloc/categories/categories_display_states.dart';
import 'package:flutter_ecommerce/domain/category/usecase/category_usecase.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class CategoriesDisplayCubit extends Cubit<CategoriesDisplayStates> {
  CategoriesDisplayCubit() : super(CategoriesLoadingState());

  Future<void> getCategories() async {
    try {
      final returnedData = await sl<GetCategoriesUsecase>().call();

      returnedData.fold(
        (message) {
          print("🔴 Error: $message");
          emit(CategoriesErrorState());
        },
        (data) {
          print("🟢 Loaded categories: ${data.length}");
          emit(CategoriesLoadedState(categories: data));
        },
      );
    } catch (e) {
      print("🔥 Exception: $e");
      emit(CategoriesErrorState());
    }
  }
}
