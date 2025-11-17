import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// static double padX = 16.w; (calculated once)
// static double get padX => 16.w; (recalculated on rebuild)
class MyDimension {

  static double? getVal(double? val){
    if(kIsWeb){
      return val?.w;
    }
    else{
      return val?.h;
    }
  }

  static double get padAll => 10.r;
  static double get padX => 10.w;
  static double get padY => getVal(10)!;
  static double get boxRadius => 8.r;
  static double get buttonHeight => getVal(190)!;
  static double get imageDefaultX => 90.w;
  static double get imageDefaultY =>getVal(190)!;
  static double get padL => 20.w;
  static double get padR => 20.w;
  static double get padT => getVal(10)!;
  static double get padB => getVal(10)!;
  static double get fieldHeight => getVal(40)!;

  // margin/space
  static double get spaceL => 10.w;
  static double get spaceR => 10.w;
  static double get spaceT => getVal(10)!;
  static double get spaceB => getVal(10)!;
  static double get spaceX => 8.w;
  static double get spaceY => getVal(8)!;
  static double get spaceAll => 10.w;

  // All Font Sizes //
  static double get fontDoubleXL => 24.sp;
  static double get fontXL       => 18.sp;
  static double get fontL        => 16.sp;
  static double get fontM        => 14.sp;
  static double get fontSS       => 12.sp;
  static double get fontS        => 10.sp;


  // border radius 
  static double  get borderRadius => 8.r;
}
