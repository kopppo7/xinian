import 'package:designer/util/color_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CheckBtn extends StatelessWidget {
  const CheckBtn({
    super.key,
    required this.text,
    this.uncheckedTextColor,
    this.checkedTextColor,
    this.fontSize,
    this.fontWeight,
    this.height,
    this.weight,
    required this.checked,
    this.uncheckedBgColor,
    this.checkedBgColor,
    this.borderColor,
    this.borderRadius,
    this.onTap,
  });
  final String text;
  final Color? uncheckedTextColor;
  final Color? checkedTextColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final double? height;
  final double? weight;
  final bool checked;
  final Color? uncheckedBgColor;
  final Color? checkedBgColor;
  final Color? borderColor;
  final BorderRadiusGeometry? borderRadius;
  final GestureTapCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height ?? 35.h,
        width: weight ?? 90.w,
        decoration: BoxDecoration(
          color: checked ? checkedBgColor ?? ColorUtil.fromHex('#FFD4AC6A') : uncheckedBgColor ?? ColorUtil.fromHex('#FFF1E8D1'),
          border: Border.all(
            color: borderColor ?? ColorUtil.fromHex('#FFD4AC6A'),
            width: 1,
          ),
          borderRadius: borderRadius ?? BorderRadius.all(Radius.circular(25.h)),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: checked ? checkedTextColor ?? Colors.white : uncheckedTextColor ?? ColorUtil.fromHex('#FFD4AC6A'),
              fontSize: fontSize ?? 14.sp,
              fontWeight: fontWeight ?? FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}
