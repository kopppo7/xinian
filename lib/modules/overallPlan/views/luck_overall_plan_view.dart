import 'package:designer/components/item_info.dart';
import 'package:designer/components/qrcode_popup.dart';
import 'package:designer/modules/overallPlan/controllers/luck_overall_plan_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tdesign_flutter/tdesign_flutter.dart';

class LuckOverallPlanView extends GetView<LuckOverallPlanController> {
  const LuckOverallPlanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            title: const Text("运势全案"),
            titleSpacing: 0,
            leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios, size: 15),
                onPressed: () {
                  Get.back();
                }),
            actions: [
              IconButton(
                  icon: Image(
                      width: 24.w,
                      height: 24.h,
                      image: const AssetImage("asset/images/share_icon.png")),
                  onPressed: () async {
                    await controller.getQrcode();
                    Navigator.of(Get.context!).push(TDSlidePopupRoute(
                        modalBarrierColor:
                            TDTheme.of(Get.context!).fontGyColor2,
                        slideTransitionFrom: SlideTransitionFrom.center,
                        builder: (context) => QRCodePopup(
                            imageUrl: controller.qrcodeImgUrl.value)));
                  })
            ]),
        body: Obx(() => ListView(padding: const EdgeInsets.all(20), children: [
              Info(
                  title: controller.detail.value.yunshizhanwangTitle,
                  content: controller.detail.value.yunshizhanwangContent ?? ""),
              Info(
                  title: "财运篇·${controller.detail.value.caiyunTitle}",
                  content: controller.detail.value.caiyunContent ?? ""),
              Info(
                  title: "事业篇·${controller.detail.value.shiyeTitle}",
                  content: controller.detail.value.shiyeContent ?? ""),
              Info(
                  title: "健康篇·${controller.detail.value.jiankangTitle}",
                  content: controller.detail.value.jiankangContent ?? ""),
              Info(
                  title: "感情篇·${controller.detail.value.ganqingTitle}",
                  content: controller.detail.value.ganqingContent ?? ""),
              Info(
                  title: "学业篇·${controller.detail.value.xueyeTitle}",
                  content: controller.detail.value.xueyeContent ?? "")
            ])));
  }
}
