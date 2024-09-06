import 'package:designer/modules/mine/controllers/mine_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MineView extends GetView<MineController> {
  const MineView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 23.w),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 50.w,
                  height: 50.h,
                  decoration: const BoxDecoration(
                    color: Color(0xFFEFEFEF),
                    shape: BoxShape.circle,
                  ),
                  margin: EdgeInsets.only(right: 20.w),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          '卡卡',
                          style: TextStyle(fontSize: 19.sp, fontWeight: FontWeight.bold,)
                        ),
                        SizedBox(width: 11.w),
                        Text(
                          '代理工号',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: const Color(0xFFF1E8D1),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '商城ID: 232233',
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: const Color(0xFF0A847E),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  '>',
                  style: TextStyle(
                      fontSize: 20.sp, color: ColorUtil.fromHex('#F1E8D1')),
                ),
              ],
            ),
            Container(
              height: 1.h,
              color: const Color(0xFF405358),
              margin: EdgeInsets.only(top: 10.h, bottom: 20.h),
            ),
            Row(
              children: [
                Text(
                  '联系客服',
                  style: TextStyle(
                      fontSize: 14.sp, color: ColorUtil.fromHex('#F1E8D1')),
                ),
                const Spacer(),
                Text(
                  '>',
                  style: TextStyle(
                      fontSize: 20.sp, color: ColorUtil.fromHex('#F1E8D1')),
                ),
              ],
            ),
          ],
        ),
      ),
    );
    // return const Text('MinePage');
  }
}
