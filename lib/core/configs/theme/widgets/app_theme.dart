import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/core/configs/theme/app_bar_theme.dart';
import 'package:flutter_ecommerce/core/configs/theme/botton_sheet_theme.dart';
import 'package:flutter_ecommerce/core/configs/theme/check_box_theme.dart';
import 'package:flutter_ecommerce/core/configs/theme/chip_Theme.dart';
import 'package:flutter_ecommerce/core/configs/theme/elevated_button_theme.dart';
import 'package:flutter_ecommerce/core/configs/theme/inpute_decoration_theme.dart';
import 'package:flutter_ecommerce/core/configs/theme/outlined_button_theme.dart';
import 'package:flutter_ecommerce/core/configs/theme/text_theme.dart';

import '../app_colors.dart';

// class AppTheme {
//   AppTheme._();
//   static ThemeData lightTheme = ThemeData(
//     useMaterial3: true,
//     brightness: Brightness.light,
//     primaryColor: AppColors.primary,
//     textTheme: TexttTheme.lightTextTheme,
//     chipTheme: TChipTheme.lightchipThemeData,
//     scaffoldBackgroundColor: Colors.white,
//     appBarTheme: TAppBarTheme.lightAppBarTheme,
//     checkboxTheme: TCheckBoxTheme.lightCheckBoxTheme,
//     bottomSheetTheme: TBottonSheetTheme.lightBottomSheetTheme,
//     elevatedButtonTheme: TElevatedButtonTheme.lightelevatedButtonTheme,
//     inputDecorationTheme: TInputeDecorationTheme.lightInputDecorationTheme,
//     outlinedButtonTheme: ToutlinedButtonTheme.lightoutlinedButtonTheme,
//   );

//   static ThemeData darkTheme = ThemeData(
//     useMaterial3: true,
//     brightness: Brightness.dark,
//     primaryColor: AppColors.primary,
//     scaffoldBackgroundColor: Colors.black,
//     textTheme: TexttTheme.darkTextTheme,
//     chipTheme: TChipTheme.darkchipThemeData,
//     appBarTheme: TAppBarTheme.darkAppBarTheme,
//     checkboxTheme: TCheckBoxTheme.darkCheckBoxTheme,
//     bottomSheetTheme: TBottonSheetTheme.darkBottomSheetTheme,
//     elevatedButtonTheme: TElevatedButtonTheme.darkElevatedButtonTheme,
//     inputDecorationTheme: TInputeDecorationTheme.darkInputDecorationTheme,
//     outlinedButtonTheme: ToutlinedButtonTheme.darkoutlinedButtonTheme,
//     //TexttTheme.darkTextTheme(),
//   );
// }

class AppTheme {
  static final appTheme = ThemeData(
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.background,
    brightness: Brightness.dark,
    fontFamily: 'CircularStd',
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: AppColors.background,
      contentTextStyle: TextStyle(color: Colors.white),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.secondBackground,
      hintStyle: const TextStyle(
        color: Color(0xffA7A7A7),
        fontWeight: FontWeight.w400,
      ),
      contentPadding: const EdgeInsets.all(16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide.none,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        elevation: 0,
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
      ),
    ),
  );
}
