import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:trustinn/style/app_colors.dart';
import 'package:trustinn/utils/app_textstyles.dart';

// ignore: must_be_immutable
class CustomButton extends StatelessWidget {
  final String name;
  Color? color;
  TextStyle? textStyle;
  Function()? onTap;
  final double? width;
  final bool isEnabled;
  bool isLoading;
  Color? borderColor;
  bool isTitleCenter;
  Color? textColor;
  double? borderRadius;

  CustomButton({super.key, required this.name, this.textColor, this.borderRadius, this.isLoading = false, this.isTitleCenter = true, this.color = Colors.green, this.textStyle, this.borderColor, this.onTap, this.width, this.isEnabled = false});

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        height: mediaQuerySize.height * 0.07,
        width: width ?? mediaQuerySize.width,
        decoration: BoxDecoration(
          border: Border.all(color: borderColor ?? Colors.transparent),
          // color: color,
          borderRadius: BorderRadius.circular(borderRadius ?? 10),
          color: color ?? Colors.green,
        ),
        child:
            isLoading
                ? SpinKitThreeInOut(color: AppColors.white, size: 35)
                : Align(
                  alignment: isTitleCenter ? Alignment.center : Alignment.centerLeft,
                  child: Padding(padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.05), child: Text(name, textAlign: TextAlign.center, style: textStyle ?? AppTextStyles.boldTextStyle().copyWith(fontSize: 14, color: textColor))),
                ),
      ),
    );
  }
}
