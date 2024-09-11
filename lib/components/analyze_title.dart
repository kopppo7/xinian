import 'package:flutter/material.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AnalyzeTitle extends StatelessWidget {
  final String title;
  const AnalyzeTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.topLeft,
      margin: EdgeInsets.fromLTRB(5.w, 0.h, 0, 8.h),
      child: Text(
        title,
        style: TextStyle(
          color: ColorUtil.fromHex('#DEB36E'),
          fontSize: 14.sp,
        ),
      ),
    );
  }
}
