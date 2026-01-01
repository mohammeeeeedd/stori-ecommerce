import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/core/configs/theme/widgets/app_theme.dart';
import 'package:flutter_ecommerce/l10n/app_localizations.dart';
import 'package:flutter_ecommerce/presentation/onBoarding/bloc/onboarding_cubit.dart';
import 'package:flutter_ecommerce/presentation/onBoarding/page/onbording_page.dart';
import 'package:flutter_ecommerce/presentation/setting/widgets/profile/locale_provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'firebase_options.dart';
import 'service_locator.dart';
import 'common/helper/shered_pref.dart';
import 'data/order/datasources/noti_service.dart';
import 'presentation/Home/features/home/presentation/bloc/user_info_display_cubit.dart';
import 'presentation/auth/bloc/logout_cubit.dart';
import 'presentation/checkout/bloc/addordercubit.dart';
import 'presentation/checkout/stripePayment/stripe_keys.dart';
import 'presentation/setting/bloc/profile_cubit.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  /// Stripe
  Stripe.publishableKey = ApiKeys.publishableKey;
  Stripe.merchantIdentifier = 'merchant.flutter.stripe.test';
  await Stripe.instance.applySettings();

  /// Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  /// Dependencies
  await initializedependences();
  await Prefs.init();
  await NotificationService.init();

  /// Permissions
  final status = await Permission.notification.status;
  if (!status.isGranted) {
    await Permission.notification.request();
  }

  /// Run App
  runApp(
    ChangeNotifierProvider(
      create: (_) => LocaleProvider(),
      child: const MyApp(),
    ),
  );

  /// Remove Splash
  FlutterNativeSplash.remove();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    final localeProvider = Provider.of<LocaleProvider>(context);
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CubitonBoarding()),
        BlocProvider(create: (_) => AddOrderCubit()),
        BlocProvider(create: (_) => LogoutCubit()),
        BlocProvider(create: (_) => UserInfoDisplayCubit()),
        BlocProvider(create: (_) => ProfileImageCubit()),
      ],
      child: MaterialApp(
        locale: localeProvider.locale, // اللغة المختارة
        supportedLocales: const [Locale('en'), Locale('ar')],
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.system,
        theme: AppTheme.appTheme,
        darkTheme: AppTheme.appTheme,
        home: Directionality(
          textDirection:
              localeProvider.locale.languageCode == 'ar'
                  ? TextDirection.rtl
                  : TextDirection.ltr,
          child: Onbording(),
        ),
      ),
    );
  }
}
