import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/domain/product/Entities/product_enttity.dart';
import 'package:flutter_ecommerce/domain/product/usecases/add_or_remove_favorite.dart';
import 'package:flutter_ecommerce/domain/product/usecases/is_favorite_usecase.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class FavoriteIconCubit extends Cubit<bool> {
  FavoriteIconCubit() : super(false);

  Future<void> isFavorite(String productId) async {
    final result = await sl<IsFavoriteUsecase>().call(params: productId);

    if (isClosed) return; // 🛑 أهم حاجة هنا

    emit(result);
  }

  Future<void> ontap(ProductEnttity product) async {
    emit(!state); //غيّر الحالة مباشرة لعمل Animation سريع

    final result = await sl<AddOrRemoveFavorireUsecase>().call(params: product);

    if (isClosed) return; // 🛑 نفس الشيء هنا

    result.fold(
      (error) => emit(!state), // لو فشل نرجّع الحالة القديمة
      (data) => emit(data), // لو نجح ن emit النتيجة
    );
  }
}
