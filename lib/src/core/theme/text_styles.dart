import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension AppTextStylesExtension on TextTheme {
  TextStyle get heading1 => TextStyle(
        height: 1.2,
        fontSize: 26.sp,
        fontWeight: FontWeight.w700,
      );

  TextStyle get cardLabel => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        height: 1.2,
        color: Colors.white,
      );

  TextStyle get cardCaption => TextStyle(
        fontSize: 10.sp,
        height: 1.0,
        color: Colors.white,
      );

  TextStyle get buttonLarge => TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
        height: 1.0,
        color: Colors.white,
      );

  TextStyle get buttonSmall => TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w600,
        height: 1.2,
        color: Colors.black,
      );

  TextStyle get badgeText => TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w700,
        height: 1.2,
        color: Colors.white,
      );

  TextStyle get optionLabel => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        height: 1.2,
        color: Colors.black,
      );

  TextStyle get optionDescription => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        height: 1.2,
        color: Colors.black,
      );

  TextStyle get videoInfo => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        height: 1.2,
        color: Colors.white.withOpacity(0.7),
      );

  TextStyle get videoTimestamp => TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
        color: Colors.white.withOpacity(0.7),
      );
}
