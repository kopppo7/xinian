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
    // 监听 ListView 的滚动事件
    ScrollController scrollController = ScrollController();

    // 监听滚动事件
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        // 当滑动到最底部时加载更多数据
        controller.getList(controller.current);
      }
    });

    return Scaffold(
      resizeToAvoidBottomInset: false,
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
                SizedBox(height: 17.h),
                SizedBox(
                  height: 45.h,
                  child: DInput(
                    showIcon: true,
                    placeholder: "请输入姓名",
                    onSubmit: (inputValue) {
                      controller.submitSearchName(inputValue);
                    },
                  ),
                ),
              ],
            ),
            Separator.sizedBox18,
            // 上滑刷新，加载更多
            Expanded(
              child: GetBuilder<DashboardController>(
                id: 'listView', // 绑定id为listView的GetBuilder
                builder: (controller) {
                  return RefreshIndicator(
                    onRefresh: controller.refreshList,
                    child: ListView.builder(
                      controller: scrollController,
                      itemCount: controller.soothsayings.length + 1,
                      itemBuilder: (context, index) {
                        // 如果是最后一项，显示提示语
                        if (index >= controller.soothsayings.length) {
                          return Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 20.h),
                              child: Text(
                                controller.hasMore.value ? "加载中..." : "没有更多数据了",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          );
                        }

                        // 安全地访问索引
                        if (index < controller.soothsayings.length) {
                          var soothsaying = controller.soothsayings[index];

                          return Container(
                            width: 332.w,
                            margin: index == 0
                                ? EdgeInsets.only(top: 0.h)
                                : EdgeInsets.only(top: 15.h),
                            decoration: BoxDecoration(
                              color: ColorUtil.fromHex('#FFF5DD'),
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                            child: Padding(
                              padding: EdgeInsets.only(
                                  top: 22.h,
                                  left: 16.w,
                                  right: 16.w,
                                  bottom: 8.h),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '姓名: ${soothsaying.name}',
                                    style: TextStyle(
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Divider(
                                    color: ColorUtil.fromHex('#FFD8CEB4'),
                                  ),
                                  Text(
                                    '性别: ${soothsaying.gender == '1' ? '男' : '女'}',
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                  Text(
                                    '生辰: ${soothsaying.birthday}',
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                  Text(
                                    '测算时间: ${soothsaying.createTime}',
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
                                      onFristTap: () => controller
                                          .goImproveLuckdetail(soothsaying),
                                      secondText: '五行结果',
                                      onSecondTap: () => controller
                                          .goSoothsayingdetail(soothsaying),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }

                        return const SizedBox.shrink();
                      },
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
