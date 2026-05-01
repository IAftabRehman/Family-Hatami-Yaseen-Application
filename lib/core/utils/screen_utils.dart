import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Utility class for responsive design scaling.
/// Provides shortcuts for width, height, and font sizing.
class AppScreenUtils {
  static double get screenWidth => ScreenUtil().screenWidth;
  static double get screenHeight => ScreenUtil().screenHeight;
  
  // Extension-like helpers if needed manually
  static double w(double width) => width.w;
  static double h(double height) => height.h;
  static double sp(double fontSize) => fontSize.sp;
  static double r(double radius) => radius.r;
}
