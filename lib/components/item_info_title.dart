import 'package:designer/common/app_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:designer/util/color_util.dart';

class TitleView extends StatelessWidget {
  final String title;
  final EdgeInsetsGeometry? margin;

  const TitleView({
    super.key,
    required this.title,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? AppConst.fillInputTitleMargin,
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
