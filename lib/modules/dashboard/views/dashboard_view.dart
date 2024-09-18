import 'package:designer/components/d_btn.dart';
import 'package:designer/components/d_input.dart';
import 'package:designer/components/separator.dart';
import 'package:designer/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../components/top_box.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(18.w),
        child: Column(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // 第一个盒子
                    TopBox(
                      imgUrl: 'asset/images/wuxingyuce.png',
                      subTitle: '查五行测运势',
                      iconUrl: 'asset/images/magic_circle_icon.png',
                      onTap: () {
                        Get.toNamed('/soothsaying');
                      },
                    ),
                    SizedBox(width: 15.w), // 两个盒子之间的间距
                    // 第二个盒子
                    TopBox(
                      imgUrl: 'asset/images/yunshitisheng.png',
                      subTitle: '大力运势提升',
                      iconUrl: 'asset/images/hand_icon.png',
                      onTap: () {
                        Get.toNamed('/improveLuck');
                      },
                    ),
                  ],
                ),
                SizedBox(height: 17.h), // 间距
                SizedBox(
                  height: 45.h,
                  child: const DInput(
                    showIcon: true,
                  ),
                ),
              ],
            ),
            Separator.sizedBox18,
            // 上滑刷新
            Expanded(
              child: Obx(
                () => RefreshIndicator(
                  onRefresh: controller.refreshList,
                  child: ListView.builder(
                    itemCount: controller.soothsayings.length,
                    itemBuilder: (context, index) {
                      return Container(
                        width: 332.w,
                        margin: index == 0
                            ? EdgeInsets.only(top: 0.h)
                            : EdgeInsets.only(top: 15.h),
                        decoration: BoxDecoration(
                            color: ColorUtil.fromHex('#FFF5DD'),
                            borderRadius: BorderRadius.circular(20.r)),
                        child: Padding(
                          padding: EdgeInsets.only(
                              top: 22.h, left: 16.w, right: 16.w, bottom: 8.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '姓名: ${controller.soothsayings[index].name}',
                                style: TextStyle(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Divider(
                                color: ColorUtil.fromHex('#FFD8CEB4'),
                              ),
                              Text(
                                '性别: ${controller.soothsayings[index].gender == '1' ? '男' : '女'}',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                ),
                              ),
                              Text(
                                '生辰: ${controller.soothsayings[index].birthday}',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                ),
                              ),
                              Text(
                                '测算时间: ${controller.soothsayings[index].createTime}',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                ),
                              ),
                              Separator.sizedBox12,
                              Center(
                                child: DBtn(
                                  width: 265.w,
                                  height: 50.h,
                                  fontSize: 12.sp,
                                  isSingle: false,
                                  fristText: '运势结果',
                                  onFristTap: () =>
                                      controller.goImproveLuckdetail(
                                          controller.soothsayings[index].id
                                              as int,
                                          controller.soothsayings[index].name
                                              as String,
                                          controller.soothsayings[index].gender
                                              as String,
                                          controller.soothsayings[index]
                                              .birthday as String),
                                  secondText: '五行结果',
                                  onSecondTap: () =>
                                      controller.goSoothsayingdetail(
                                          controller.soothsayings[index].id
                                              as int,
                                          controller.soothsayings[index].name
                                              as String,
                                          controller.soothsayings[index].gender
                                              as String,
                                          controller.soothsayings[index]
                                              .birthday as String),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
