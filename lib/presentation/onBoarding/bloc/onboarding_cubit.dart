import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/common/helper/shered_pref.dart';
import 'package:flutter_ecommerce/domain/auth/usecase/isloadding_usecase.dart';
import 'package:flutter_ecommerce/service_locator.dart';
import 'onboarding_state.dart';

class CubitonBoarding extends Cubit<OnBoardingState> {
  bool _checked = false; // لمنع emit أكثر من مرة

  CubitonBoarding() : super(LoadingOnBording()) {
    onBoardingStart();
  }

  void onBoardingStart() async {
    if (_checked) return;
    _checked = true;

    print("Starting OnBoarding check...");

    bool onboardingSeen = Prefs.getBool("onboarding_seen") ?? false;
    print("Onboarding seen? $onboardingSeen");

    if (!onboardingSeen) {
      emit(ShowOnboarding());
      return;
    }

    var isLoading = await sl<IsloaddingUsecase>().call();
    if (isLoading) {
      emit(AuthenticatedOnBoarding());
    } else {
      emit(UnAuthenticatedOnBoarding());
    }
  }
}
