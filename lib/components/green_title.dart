import 'package:flutter/material.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GreenTitle extends StatelessWidget {
  final String title;
  const GreenTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.topLeft,
      margin: EdgeInsets.only(top: 22.h, left: 0.0, right: 0.0, bottom: 10.h),
      child: Text(
        title,
        style: TextStyle(
          color: ColorUtil.fromHex('#0F8B7D'),
          fontSize: 16.sp,
        ),
      ),
    );
  }
}
