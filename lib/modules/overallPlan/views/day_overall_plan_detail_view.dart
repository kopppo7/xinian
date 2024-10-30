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
          icon: const Icon(Icons.arrow_back_ios, size: 15),
          onPressed: () {
            Get.back();
          },
        ),
        actions: [
          IconButton(
            icon: Image(
              width: 24.w,
              height: 24.h,
              image: const AssetImage("asset/images/share_icon.png"),
            ),
            onPressed: () async {
              await controller.getQrcode();
              Navigator.of(Get.context!).push(
                TDSlidePopupRoute(
                  modalBarrierColor: TDTheme.of(Get.context!).fontGyColor2,
                  slideTransitionFrom: SlideTransitionFrom.center,
                  builder: (context) => QRCodePopup(imageUrl: controller.qrcodeImgUrl.value),
                ),
              );
            },
          ),
        ],
      ),
      body: Obx(
        () => ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const AnalyzeTitle(title: "基础信息"),
            _basicView(),
            GreenTitle(title: controller.detail.value.content ?? ""),
            Info(
              title: "财运方面",
              content: controller.detail.value.caiyunContent ?? "",
            ),
            Info(
              title: "感情方面",
              content: controller.detail.value.ganqingContent ?? "",
            ),
            Info(
              title: "健康方面",
              content: controller.detail.value.jiankangContent ?? "",
            ),
            Info(
              title: "事业方面",
              content: controller.detail.value.shiyeContent ?? "",
            ),
            Info(
              title: "流月运势方面",
              content: controller.detail.value.liuyueContent ?? "",
            ),
          ],
        ),
      ),
    );
  }
}

_basicView() {
  var customTextLeft = TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w100);
  var customTextRight = TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w100);
  final controller = Get.find<DayOverallPlanDetailController>();
  return Container(
    alignment: Alignment.topLeft,
    child: Column(
      children: [
        Obx(
          () => Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13.r),
              color: ColorUtil.fromHex("#F1E8D1"),
            ),
            padding: EdgeInsets.fromLTRB(18.w, 17.h, 21.w, 14.h),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("姓名：", style: customTextLeft),
                    Text(
                      controller.detail.value.name ?? "",
                      style: customTextRight,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("性别：", style: customTextLeft),
                    Text(
                      controller.detail.value.gender == 0 ? '女' : '男',
                      style: customTextRight,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("生肖：", style: customTextLeft),
                    Text(
                      controller.detail.value.shengxiao ?? "",
                      style: customTextRight,
                    ),
                  ],
                ),
                Container(
                  alignment: Alignment.topLeft,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("出生时间：", style: customTextLeft),
                      Expanded(
                        child: Text(
                          controller.detail.value.birthday ?? "",
                          style: customTextRight,
                          textAlign: TextAlign.right,
                          overflow: TextOverflow.visible,
                          softWrap: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
