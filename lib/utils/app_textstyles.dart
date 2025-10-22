import 'package:flutter/material.dart';
import 'package:trustinn/style/app_colors.dart';

class AppTextStyles {
  static TextStyle simpleTextStyle() {
    return TextStyle(color: AppColors.black, fontSize: 14, fontWeight: FontWeight.w400, fontFamily: "medium");
  }

  static TextStyle boldTextStyle() {
    return const TextStyle(fontFamily: "regular", color: AppColors.black, fontSize: 18, fontWeight: FontWeight.bold);
  }
}
