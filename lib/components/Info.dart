import 'package:flutter/material.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Info extends StatelessWidget {
  final String? title;
  const Info({this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.topLeft,
      child: Column(
        children: [
          Container(
            alignment: Alignment.topLeft,
            margin: EdgeInsets.fromLTRB(5.w, 20.h, 0, 8.h),
            child: Text(
              title?? "",
              style: TextStyle(
                color: ColorUtil.fromHex('#DEB36E'),
              ),
            )
          ),
          Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(13.r),
                color: const Color(0xFFF1E8D1),
              ),
              padding: EdgeInsets.all(17.w),
              child: Text(
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14.sp
                  ),
                  '''选择高品质黄水晶:黄水晶在五行中属士，对于你这个五行水旺土旺缺木的人来说，是一种非常适合的招财宝石。选择颜色鲜艳、透明度高、无瑕疵的黄水晶，其能量更加强大。
佩戴方式:
可以选择佩戴黄水晶手链、项链或戒指。手链佩戴在左手，据说左手进财，可以更好地接收黄水晶的财运能量。项链可以佩戴在靠近心脏的位置，增强心灵的感应。戒指则可以根据个人喜好选择佩戴在不同的手指上，每个手指都有不同的寓意和能量。'''))
        ],
      ),
    );
  }
}
