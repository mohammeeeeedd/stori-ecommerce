import 'package:flutter_bloc/flutter_bloc.dart';

class AgeSelectionCubit extends Cubit<String> {
  AgeSelectionCubit() : super('select age');

  void selectAge(String age) {
    emit(age);
  }
}
