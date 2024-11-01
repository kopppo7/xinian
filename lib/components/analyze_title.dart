import 'package:designer/common/app_const.dart';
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
      margin: AppConst.detailTitleMargin,
      child: Text(title, style: TextStyle(color: ColorUtil.fromHex('#DEB36E'), fontSize: 14.sp)),
    );
  }
}
