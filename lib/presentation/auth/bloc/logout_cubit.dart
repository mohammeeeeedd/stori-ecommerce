import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/domain/auth/usecase/logout_usecase.dart';
import 'package:flutter_ecommerce/presentation/auth/bloc/logout_states.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class LogoutCubit extends Cubit<LogoutStates> {
  LogoutCubit() : super(LogoutInitial());

  Future<void> logout() async {
    emit(LogoutLoading());
    final result = await sl<LogoutUsecase>().call();
    result.fold(
      (error) => emit(LogoutError(message: error.toString())),
      (success) => emit(LogoutSuccess()),
    );
  }
}
