import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../helpers/font_weight_helper.dart';
import 'colors_manager.dart';
//
class StylesManager {

  static TextStyle googleFont24LightMedium = GoogleFonts.inter(
    fontSize: 24.sp,
    fontWeight: FontWeightHelper.regular,
    color: ColorsManager.primaryLight,
  );
  static TextStyle googleFont20LightMedium = GoogleFonts.inter(
    fontSize: 20.sp,
    fontWeight: FontWeightHelper.regular,
    color: ColorsManager.primaryLight,
  );
  static TextStyle googleFont24DarkBold = GoogleFonts.inter(
    fontSize: 24.sp,
    fontWeight: FontWeightHelper.bold,
    color: ColorsManager.primaryDark,
  );
  static TextStyle googleFont20LightBold = GoogleFonts.inter(
    fontSize: 20.sp,
    fontWeight: FontWeightHelper.bold,
    color: ColorsManager.primaryLight,
  );
}
