import 'package:flutter/material.dart';

import 'app_colors.dart';

class Themes {
  static ThemeData darkTheme(BuildContext context) {
    return ThemeData(
      brightness: Brightness.dark,
      textTheme: Theme.of(
        context,
      ).textTheme.apply(bodyColor: Colors.white, displayColor: Colors.white),

      primaryColor: AppColors.activeColor,
      hintColor: Colors.grey,
      scaffoldBackgroundColor: AppColors.backgroundLevel1,
      appBarTheme: AppBarTheme(color: AppColors.backgroundLevel1),
    );
  }

  static ThemeData whiteTheme(BuildContext context) {
    return ThemeData(
      brightness: Brightness.light,
      textTheme: Theme.of(context).textTheme.apply(
        bodyColor: AppColors.black,
        displayColor: AppColors.black,
      ),
      scaffoldBackgroundColor: AppColors.grey,
      primaryColor: AppColors.activeColor,
      hintColor: Colors.white,
      iconTheme: IconThemeData(color: AppColors.foregroundColor),
      appBarTheme: AppBarTheme(
        color: AppColors.white,
        iconTheme: IconThemeData(color: AppColors.foregroundColor),
        toolbarTextStyle: TextStyle(color: AppColors.black),
      ),
    );
  }
}
