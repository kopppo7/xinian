import 'package:designer/common/app_const.dart';
import 'package:designer/components/analyze_title.dart';
import 'package:designer/components/green_title.dart';
import 'package:designer/components/item_info.dart';
import 'package:designer/components/qrcode_popup.dart';
import 'package:designer/modules/overallPlan/controllers/day_overall_plan_detail_controller.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tdesign_flutter/tdesign_flutter.dart';

class DayOverallPlanDetailView extends GetView<DayOverallPlanDetailController> {
  const DayOverallPlanDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("日柱生肖全案"),
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Get.back();
          },
        ),
        actions: [
          IconButton(
            icon: Image(width: 24.w, height: 24.h, image: const AssetImage("asset/images/share_icon.png")),
            onPressed: () {
              controller.throttle.run(() async {
                await controller.getQrcode();
                Navigator.of(Get.context!).push(
                  TDSlidePopupRoute(
                    modalBarrierColor: TDTheme.of(Get.context!).fontGyColor2,
                    slideTransitionFrom: SlideTransitionFrom.center,
                    builder: (context) => QRCodePopup(imageUrl: controller.qrcodeImgUrl.value),
                  ),
                );
              });
            },
          ),
        ],
      ),
      body: Obx(
        () => ListView.builder(
          padding: AppConst.pagePadding,
          itemCount: (controller.detail.value.dataList?.length ?? 0) + 1, // 额外加一项用于顶部内容
          itemBuilder: (context, index) {
            if (index == 0) {
              // 第一个item作为顶部额外内容
              return Column(
                children: [
                  const AnalyzeTitle(title: "基础信息"),
                  _basicView(),
                  GreenTitle(title: controller.detail.value.content ?? ""),
                ],
              );
            } else {
              final item = controller.detail.value.dataList![index - 1];
              return Info(
                title: item.title ?? "",
                content: item.introduce ?? "",
              );
            }
          },
        ),
      ),
    );
  }

  _basicView() {
    var customTextLeft = TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w100);
    var customTextRight = TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w100);
    final controller = Get.find<DayOverallPlanDetailController>();
    return Container(
      alignment: Alignment.topLeft,
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(13.r), color: ColorUtil.fromHex("#F1E8D1")),
            padding: AppConst.detailInfoPadding,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text("姓名：", style: customTextLeft), Obx(() => Text(controller.detail.value.name ?? "", style: customTextRight))],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("性别：", style: customTextLeft),
                    Obx(() => Text(controller.detail.value.gender == 0 ? '女' : '男', style: customTextRight))
                  ],
                ),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text("生肖：", style: customTextLeft),
                  Obx(() => Text(controller.detail.value.shengxiao ?? "", style: customTextRight)),
                ]),
                Container(
                  alignment: Alignment.topLeft,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("出生时间：", style: customTextLeft),
                      Text(
                        controller.detail.value.birthday ?? "",
                        style: customTextRight,
                        textAlign: TextAlign.right,
                        overflow: TextOverflow.visible,
                        softWrap: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
