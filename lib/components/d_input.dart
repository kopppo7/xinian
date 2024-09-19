import 'package:designer/common/app_const.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DInput extends StatelessWidget {
  const DInput({
    super.key,
    this.showIcon = false,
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
  });

  final bool showIcon;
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

    return TextField(
      enabled: enabled,
      controller: controller,
      decoration: InputDecoration(
        border: UnderlineInputBorder(
          borderRadius: BorderRadius.circular(24.r),
        ),
        filled: true,
        fillColor: bgColor ?? ColorUtil.fromHex('#FFF5DD'),
        prefixIcon: prefixIcon,
        hintStyle: TextStyle(
          color: placeholderColor ?? ColorUtil.fromHex('#FF7D8592'),
          fontSize: fontSize ?? 14.sp,
          height: 2.5,
        ),
        hintText: placeholder ?? AppConst.placeholder,
        labelText: text,
        labelStyle: TextStyle(
          color: textColor ?? ColorUtil.fromHex('#FF0A1629'),
          fontSize: fontSize ?? 14.sp,
          height: 2,
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 14.w),
      ),
      onSubmitted: onSubmit, // 点击回车时
    );
  }
}
