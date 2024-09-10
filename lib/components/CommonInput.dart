import 'package:flutter/material.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommonInput extends StatelessWidget {
  final hintText;
  const CommonInput({required this.hintText, super.key});

  @override
  Widget build(BuildContext context) {
    var customBorder = OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: const BorderSide(style: BorderStyle.none));

    return Material(
      child: TextField(
        decoration: InputDecoration(
          border: customBorder,
          enabledBorder: customBorder,
          focusedBorder: customBorder,
          focusedErrorBorder: customBorder,
          errorBorder: customBorder,
          filled: true,
          fillColor: ColorUtil.fromHex('#FFF5DD'),
          hintText: hintText,
          hintStyle: TextStyle(
            color: ColorUtil.fromHex('#7D8592'),
            fontSize: 14.sp,
          ),
          prefixIcon: Icon(Icons.search, color: ColorUtil.fromHex('DEB36E')),
          // border: OutlineInputBorder(
          //   borderRadius: BorderRadius.circular(20.r),
          //   borderSide: BorderSide.none,
          // ),
          contentPadding: EdgeInsets.symmetric(horizontal: 16.sp),
        ),
        style: TextStyle(fontSize: 16.sp),
      ),
    );
  }
}
