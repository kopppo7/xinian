import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:designer/util/color_util.dart';
import 'package:get/get.dart';

class topBox extends StatelessWidget {
  final String imgUrl;
  final String subTitle;
  final String iconUrl;
  final VoidCallback onTap;

  const topBox(
      {required this.onTap,
      required this.imgUrl,
      required this.subTitle,
      required this.iconUrl,
      super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.only(
          top: 22.h,
          bottom: 16.h,
          left: 19.w,
          right: 18.w,
        ),
        width: 162.w,
        height: 134.h,
        decoration: BoxDecoration(
          color: ColorUtil.fromHex('#F1E8D1'),
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image(width: 96.w, height: 29.h, image: AssetImage(imgUrl)),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(width: 6.w),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    subTitle,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: ColorUtil.fromHex('#0F8B7D'),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Image(
                    width: 39.w,
                    height: 38.h,
                    image: AssetImage(iconUrl),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
