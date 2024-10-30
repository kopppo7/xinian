import 'package:designer/common/app_const.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DInput extends StatelessWidget {
  const DInput(
      {super.key,
      this.showIcon = false,
      this.height,
      this.icon,
      this.text,
      this.textColor,
      this.fontSize,
      this.placeholder,
      this.placeholderColor,
      this.bgColor,
      this.enabled,
      this.onSubmit,
      this.controller,
      this.obscureText = false,
      this.suffixView});
  final bool showIcon;
  final double? height;
  final Icon? icon;
  final String? text;
  final Color? textColor;
  final double? fontSize;
  final String? placeholder;
  final Color? placeholderColor;
  final Color? bgColor;
  final bool? enabled;
  final Function(String)? onSubmit;
  final TextEditingController? controller;
  final bool obscureText;
  final Widget? suffixView;

  @override
  Widget build(BuildContext context) {
    Icon? prefixIcon;
    if (showIcon) {
      prefixIcon = icon ??
          Icon(
            Icons.search,
            color: ColorUtil.fromHex('#FFD4AC6A'),
          );
    }

    return SizedBox(
        height: height ?? 48.h,
        child: Stack(
          children: [
            TextField(
              enabled: enabled,
              controller: controller,
              obscureText: obscureText,
              style: TextStyle(
                color: textColor ?? ColorUtil.fromHex('#FF0A1629'),
                fontSize: fontSize ?? 14.sp,
              ),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(height ?? 48.h / 2),
                  borderSide: BorderSide.none,
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 18.w),
                filled: true,
                fillColor: bgColor ?? ColorUtil.fromHex('#FFF5DD'),
                prefixIcon: prefixIcon,
                hintStyle: TextStyle(
                  color: placeholderColor ?? ColorUtil.fromHex('#FF7D8592'),
                  fontSize: fontSize ?? 14.sp,
                ),
                hintText: placeholder ?? AppConst.placeholder,
                labelText: text,
                labelStyle: TextStyle(
                  color: textColor ?? ColorUtil.fromHex('#FF0A1629'),
                  fontSize: fontSize ?? 14.sp,
                ),
              ),
              onSubmitted: onSubmit,
            ),
            Positioned(
              right: 10.0,
              top: 0.0,
              bottom: 0.0,
              child: GestureDetector(
                child: Align(
                  alignment: Alignment.center,
                  child: suffixView,
                ),
              ),
            ),
          ],
        ));
  }
}
