// user_info_display_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/domain/auth/usecase/get_user_usecase.dart';
import 'package:flutter_ecommerce/presentation/Home/features/home/presentation/bloc/user_info_display_state.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class UserInfoDisplayCubit extends Cubit<UserInfoDisplayState> {
  UserInfoDisplayCubit() : super(UserInfoloading());

  void getUserInfo() async {
    try {
      print('🟡 Cubit: Fetching user info...');
      var returnUserInfo = await sl<GetUserUsecase>().call();
      print('🟢 Cubit: Response received: $returnUserInfo');

      returnUserInfo.fold(
        (message) {
          print('🔴 Cubit: Error -> $message');
          emit(UserInfoError());
        },
        (data) {
          if (data == null) {
            emit(UserInfoError());
          } else {
            print('🟢 Cubit: Loaded user -> ${data.email}');
            emit(UserInfoLoaded(userEntity: data));
          }
        },
      );
    } catch (e, stack) {
      print('🔥 Cubit Exception: $e');
      print(stack);
      emit(UserInfoError());
    }
  }
}
