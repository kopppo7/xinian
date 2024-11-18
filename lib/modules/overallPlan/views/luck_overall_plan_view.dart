import 'package:designer/common/app_const.dart';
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
          itemCount: controller.detail.value.dataList?.length ?? 0,
          itemBuilder: (context, index) {
            final item = controller.detail.value.dataList![index];
            return Info(
              title: item.title ?? "",
              content: item.introduce ?? "",
            );
          },
        ),
      ),
    );
  }
}
