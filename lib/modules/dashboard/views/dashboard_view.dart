import 'package:designer/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(18.w),
        child: Column(
          children: [
            // 上部两个盒子
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // 第一个盒子
                Container(
                  width: 162.w,
                  height: 134.h,
                  decoration: BoxDecoration(
                    color: ColorUtil.fromHex('#F1E8D1'),
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  child: Column(
                    children: [
                      Image(
                        width: 96.w,
                        height: 29.h,
                        image: const AssetImage('asset/images/wuxingyuce.png'),
                      ),
                      Text(
                        '查五行测运势',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: ColorUtil.fromHex('#0F8B7D')
                        ),
                      ),
                      Image(
                        width: 39.w,
                        height: 38.h,
                        image: const AssetImage('asset/images/magic_circle_icon.png'),
                      )
                    ],
                  )
                ),
                SizedBox(width: 15.w), // 两个盒子之间的间距
                // 第二个盒子
                Container(
                  width: 162.w,
                  height: 134.h,
                  decoration: BoxDecoration(
                    color: ColorUtil.fromHex('#F1E8D1'),
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  child: Column(
                    children: [
                      Image(
                        width: 96.w,
                        height: 29.h,
                        image: const AssetImage('asset/images/yunshitisheng.png'),
                      ),
                      Text(
                        '大力运势提升',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: ColorUtil.fromHex('#0F8B7D')
                        ),
                      ),
                      Image(
                        width: 39.w,
                        height: 38.h,
                        image: const AssetImage('asset/images/hand_icon.png'),
                      )
                    ],
                  )
                ),
              ],
            ),
            SizedBox(height: 20.h), // 两个盒子和输入框之间的间距
            // 输入框
            TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: ColorUtil.fromHex('#FFF5DD'),
                hintText: '请输入姓名搜索',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.r),
                  borderSide: BorderSide.none,
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 16.sp),
              ),
              style: TextStyle(fontSize: 16.sp),
            ),
          ],
        ),
      ),
    );
  
    // return const Text('DashboardViewwww');
  }

}
