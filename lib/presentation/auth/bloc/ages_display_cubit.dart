import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/domain/auth/usecase/get_ages.dart';
import 'package:flutter_ecommerce/service_locator.dart';
import 'ages_display_states.dart';

class AgesDisplayCubit extends Cubit<AgesDisplayStates> {
  AgesDisplayCubit() : super(LoadingState());

  Future<void> getAges() async {
    // 🔹 جلب البيانات من Firestore من collection باسم 'Ages'
    var returnedData = await sl<GetAgesUsecase>().call();

    returnedData.fold(
      (message) => emit(ErrorState(message: message)),
      (data) => emit(LoadedState(ages: data)),
    );

    // تحويل كل مستند Map<String, dynamic>
  }
}
