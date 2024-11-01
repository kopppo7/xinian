import 'package:designer/components/d_input.dart';
import 'package:designer/components/separator.dart';
import 'package:designer/modules/ninePalaces/controllers/nine_palaces_controller.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class NinePalacesView extends GetView<NinePalacesController> {
  const NinePalacesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: false,
        body: SafeArea(
            child: Padding(
          padding: EdgeInsets.all(18.w),
          child: Column(children: [
            SizedBox(
              height: 45.h,
              child: DInput(
                controller: controller.searchVal,
                showIcon: true,
                placeholder: "请输入方位搜索",
                onSubmit: (inputValue) {
                  controller.refreshList(name: inputValue);
                },
                suffixView: GestureDetector(
                  onTap: controller.toHouseTypeTest,
                  child: SizedBox(
                    width: 110.w,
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
                          const Text("居家九宫"),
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
                    physics: const AlwaysScrollableScrollPhysics(), // 确保可以一直滚动
                    controller: _createScrollController(controller),
                    itemCount: controller.homeNinePalacess.length + 1,
                    itemBuilder: (context, index) {
                      if (index < controller.homeNinePalacess.length) {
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
            )
          ]),
        )));
  }

  
ScrollController _createScrollController(NinePalacesController controller) {
  ScrollController scrollController = ScrollController();
  scrollController.addListener(() {
    if (scrollController.position.pixels ==
        scrollController.position.maxScrollExtent) {
      controller.getList(controller.current.value);
    }
  });
  return scrollController;
}

Widget _buildListItem(NinePalacesController controller, int index) {
  var homeNinePalace = controller.homeNinePalacess[index];
  return GestureDetector(
    onTap: () => controller.toDirectionDisabuse(homeNinePalace),
    child: Container(
      padding: EdgeInsets.symmetric(vertical: 0, horizontal: 16.w),
      width: 343.w,
      height: 47.h,
      decoration: BoxDecoration(
          color: ColorUtil.fromHex('#F1E8D1'),
          borderRadius: BorderRadius.all(Radius.circular(8.w))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(homeNinePalace.title ?? ""),
          const Icon(Icons.chevron_right)
        ],
      ),
    ),
  );
}

Widget _buildLoadingIndicator(NinePalacesController controller) {
  return Center(
    child: Padding(
      padding: EdgeInsets.symmetric(vertical: 20.h),
      child: Obx(() => Text(
        controller.hasMore.value ? "加载中..." : "没有更多数据了",
        style: TextStyle(fontSize: 14.sp, color: Colors.grey),
      )),
    ),
  );
}

}
