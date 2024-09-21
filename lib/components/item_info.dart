import 'package:flutter/material.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Info extends StatelessWidget {
  final String? title;
  final bool? isShare;
  final String content;
  final VoidCallback? clickIsShare;
  const Info(
      {this.title, this.isShare = false, super.key, required this.content, this.clickIsShare});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      alignment: Alignment.topLeft,
      child: Column(
        children: [
          Container(
              width: 1.sw,
              margin: EdgeInsets.fromLTRB(5.w, 20.h, 0, 8.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title ?? "",
                    style: TextStyle(
                      color: ColorUtil.fromHex('#DEB36E'),
                      fontSize: 14.sp,
                    ),
                  ),
                  Visibility(
                      visible: isShare ?? false,
                      child: GestureDetector(
                        onTap: clickIsShare,
                        child: Container(
                        width: 69.w,
                        height: 28.h,
                        decoration: BoxDecoration(
                          color: ColorUtil.fromHex('#DEB36E'),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image(
                              width: 14.w,
                              height: 14.h,
                              image: const AssetImage(
                                  "asset/images/share_icon.png"),
                            ),
                            SizedBox(
                              width: 7.w,
                            ),
                            Text(
                              "分享",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14.sp,
                              ),
                            )
                          ],
                        ),
                      ),
                      )
                      ),
                ],
              )),
          Container(
              width: 1.sw,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(13.r),
                color: const Color(0xFFF1E8D1),
              ),
              padding: EdgeInsets.all(17.w),
              child: Text(content,
                  style:
                      TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp)))
        ],
      ),
    );
  }
}
