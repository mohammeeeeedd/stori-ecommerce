import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/bloc/botton/bloc_state.dart';
import 'package:flutter_ecommerce/core/usecase/usecase.dart';

class ButtonCubit extends Cubit<ButtonState> {
  ButtonCubit() : super(InitialState());

  Future<void> execute({dynamic params, required UseCase useCase}) async {
    emit(ButtonLoadingState());
    try {
      Either returnData = await useCase.call(params: params);
      returnData.fold(
        (message) =>
            emit(ButtonErrorState(message: message ?? "Something went wrong")),
        (data) => emit(ButtonLoadedState()),
      );
    } catch (e) {
      emit(ButtonErrorState(message: e.toString()));
    }
  }
}
