import 'package:designer/common/app_const.dart';
import 'package:designer/components/d_btn.dart';
import 'package:designer/components/d_input.dart';
import 'package:designer/components/list_view.dart';
import 'package:designer/components/separator.dart';
import 'package:designer/models/soothsaying.dart';
import 'package:designer/modules/fiveElements/components/top_box.dart';
import 'package:designer/modules/fiveElements/controllers/five_elements_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class FiveElementsView extends GetView<FiveElementsController> {
  const FiveElementsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: AppConst.pagePadding,
        child: Column(children: [
          _buildTopBoxs(controller),
          Separator.sizedBox18h,
          // 上滑刷新，加载更多
          Expanded(
            child: Obx(() {
              return RefreshIndicator(
                onRefresh: () => controller.refreshList(isPull: true),
                child: ListView.separated(
                  physics: const AlwaysScrollableScrollPhysics(), // 确保可以一直滚动
                  controller: _createScrollController(controller),
                  itemCount: controller.soothsayings.length + 1,
                  itemBuilder: (context, index) {
                    if (index < controller.soothsayings.length) {
                      return _buildListItem(controller, index);
                    } else {
                      return _buildLoadingIndicator(controller);
                    }
                  },
                  separatorBuilder: (context, index) => const SizedBox(),
                ),
              );
            }),
          )
        ]),
      ),
    );
  }

  ScrollController _createScrollController(FiveElementsController controller) {
    ScrollController scrollController = ScrollController();
    scrollController.addListener(() {
      if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {
        controller.getList(controller.current.value);
      }
    });
    return scrollController;
  }

  Widget _buildListItem(FiveElementsController controller, int index) {
    var soothsaying = controller.soothsayings[index];
    return ListItemView(
      soothsaying: soothsaying,
      margin: index == 0 ? EdgeInsets.only(top: 0.h) : EdgeInsets.only(top: 18.h),
      controls: _buildControls(controller, soothsaying),
    );
  }

  Widget _buildControls(FiveElementsController controller, Soothsaying soothsaying) {
    return Center(
      child: DBtn(
        width: 265.w,
        height: 50.h,
        fontSize: 12.sp,
        isSingle: false,
        fristText: '运势结果',
        onFristTap: () => controller.goImproveLuckdetail(soothsaying),
        secondText: '五行结果',
        onSecondTap: () => controller.goSoothsayingdetail(soothsaying),
      ),
    );
  }

  Widget _buildLoadingIndicator(FiveElementsController controller) {
    return Container(
      margin: AppConst.hasMoreModeMargin,
      child: Center(
        child: Text(controller.hasMore.value ? "加载中..." : "没有更多数据了", style: TextStyle(fontSize: 14.sp, color: Colors.grey)),
      ),
    );
  }

  Widget _buildTopBoxs(FiveElementsController controller) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        // 第一个盒子
        TopBox(
            imgUrl: 'asset/images/wuxingyuce.png',
            subTitle: '查五行测运势',
            iconUrl: 'asset/images/magic_circle_icon.png',
            onTap: controller.goSoothsaying),
        // 第二个盒子
        TopBox(
          imgUrl: 'asset/images/yunshitisheng.png',
          subTitle: '大力运势提升',
          iconUrl: 'asset/images/hand_icon.png',
          onTap: controller.goImproveLuckdetail,
        ),
      ]),
      Separator.sizedBox18h,
      SizedBox(
        height: 45.h,
        child: DInput(
          controller: controller.searchVal,
          showIcon: true,
          placeholder: "请输入姓名搜索",
          onSubmit: (inputValue) {
            controller.refreshList(name: inputValue);
          },
        ),
      ),
    ]);
  }
}
