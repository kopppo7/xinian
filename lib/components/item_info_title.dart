import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:designer/util/color_util.dart';

class TitleView extends StatelessWidget {
  final String title;
  const TitleView({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.topLeft,
      child: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w100,
          fontSize: 14.sp,
          color: ColorUtil.fromHex("#DEB36E"),
          decoration: TextDecoration.none,
        ),
      ),
    );
  }
}