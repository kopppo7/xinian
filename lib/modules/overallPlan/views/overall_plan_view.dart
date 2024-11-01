import 'package:designer/components/d_btn.dart';
import 'package:designer/components/d_input.dart';
import 'package:designer/components/list_view.dart';
import 'package:designer/components/separator.dart';
import 'package:designer/models/soothsaying.dart';
import 'package:designer/modules/overallPlan/controllers/overall_plan_controller.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OverallPlanView extends GetView<OverallPlanController> {
  const OverallPlanView({super.key});

  @override
  Widget build(BuildContext context) {
    // 监听 ListView 的滚动事件
    ScrollController scrollController = ScrollController();

    // 监听滚动事件
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        // 当滑动到最底部时加载更多数据
        controller.getList(controller.current.value);
      }
    });

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(18.w),
          child: Column(
            children: [
              SizedBox(
                height: 45.h,
                child: DInput(
                  controller: controller.searchVal,
                  showIcon: true,
                  placeholder: "请输入姓名搜索",
                  onSubmit: (inputValue) {
                    controller.refreshList(name: inputValue);
                  },
                  suffixView: GestureDetector(
                    onTap: controller.toOverallPlanInfoFill,
                    child: SizedBox(
                      width: 80.w,
                      child: Container(
                        color: Colors.transparent,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                                width: 1.w,
                                height: 28.h,
                                color: ColorUtil.fromHex('#D8CEB4')),
                            Separator.sizedBox16w,
                            const Text("测算"),
                            Separator.sizedBox8w,
                            Icon(Icons.add_circle_outline,
                                color: ColorUtil.fromHex('#B3840B'), size: 20)
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Separator.sizedBox18,
              // 上滑刷新，加载更多
              Expanded(
                child: Obx(() {
                  return RefreshIndicator(
                    onRefresh: () => controller.refreshList(isPull: true),
                    child: ListView.separated(
                      physics:
                          const AlwaysScrollableScrollPhysics(), // 确保可以一直滚动
                      controller: _createScrollController(controller),
                      itemCount: controller.soothsayings.length + 1,
                      itemBuilder: (context, index) {
                        if (index < controller.soothsayings.length) {
                          return _buildListItem(controller, index);
                        } else {
                          return _buildLoadingIndicator(controller);
                        }
                      },
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 15.h),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  ScrollController _createScrollController(OverallPlanController controller) {
    ScrollController scrollController = ScrollController();
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        controller.getList(controller.current.value);
      }
    });
    return scrollController;
  }

  Widget _buildListItem(OverallPlanController controller, int index) {
    var soothsaying = controller.soothsayings[index];
    return ListItemView(
      soothsaying: soothsaying,
      margin:
          index == 0 ? EdgeInsets.only(top: 0.h) : EdgeInsets.only(top: 15.h),
      controls: _buildControls(controller, soothsaying),
    );
  }

  Widget _buildControls(
      OverallPlanController controller, Soothsaying soothsaying) {
    return Center(
      child: DBtn(
        width: 265.w,
        height: 50.h,
        fontSize: 12.sp,
        isSingle: false,
        fristText: '生肖运程',
        onFristTap: () => controller.goOverallPlanDetail(soothsaying),
        secondText: '日柱生肖',
        onSecondTap: () => controller.goDayOverallPlanDetail(soothsaying),
      ),
    );
  }

  Widget _buildLoadingIndicator(OverallPlanController controller) {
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
}
