import 'package:designer/components/item_info.dart';
import 'package:designer/components/logo.dart';
import 'package:designer/components/analyze_title.dart';
import 'package:designer/modules/improveLuck/controllers/improve_luck_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:designer/util/color_util.dart';
import 'package:tdesign_flutter/tdesign_flutter.dart';

class ImproveLuckDetailView extends GetView<ImproveLuckDetailController> {
  const ImproveLuckDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("运势提升"),
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 15),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Center(
            child: LogoImg(),
          ),
          SizedBox(height: 42.h),
          const AnalyzeTitle(title: "基本命盘"),
          basicView(),
          Obx(() => Info(
              title: "运势分析",
              isShare: true,
              content: controller.detail.value.yunshifenxi ?? "",
              clickIsShare: () {
                Navigator.of(context).push(
                  TDSlidePopupRoute(
                    modalBarrierColor: TDTheme.of(context).fontGyColor2,
                    slideTransitionFrom: SlideTransitionFrom.center,
                    builder: (context) => _buildQRCodePopup(context),
                  ),
                );
              }))
        ],
      ),
    );
  }
}

Widget _buildQRCodePopup(BuildContext context) {
  final controller = Get.find<ImproveLuckDetailController>();
  return Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(10)),
    child: Image.network(
      controller.qrcodeImgUrl,
      width: 200,
      height: 200,
      fit: BoxFit.cover,
      loadingBuilder: (BuildContext context, Widget child,
          ImageChunkEvent? loadingProgress) {
        if (loadingProgress == null) {
          return child;
        }
        return const Center(child: CircularProgressIndicator());
      },
      errorBuilder:
          (BuildContext context, Object error, StackTrace? stackTrace) {
        return const Center(child: Icon(Icons.error));
      },
    ),
  );
}

basicView() {
  var customTextLeft = TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w100);
  var customTextRight = TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w100);
  final controller = Get.find<ImproveLuckDetailController>();
  return Container(
    alignment: Alignment.topLeft,
    child: Obx(
      () => Column(
        children: [
          Container(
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
                      Text(controller.detail.value.name ?? "",
                          style: customTextRight)
                    ]),
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("性别：", style: customTextLeft),
                      Text(controller.detail.value.gender == '0' ? "女" : "男",
                          style: customTextRight)
                    ]),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("出生时间：", style: customTextLeft),
                    Text(controller.detail.value.birthday ?? "",
                        style: customTextRight),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("八字：", style: customTextLeft),
                    Text(controller.detail.value.bazi ?? "",
                        style: customTextRight),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("自身五行：", style: customTextLeft),
                    Text(controller.detail.value.zishenwuxing ?? "",
                        style: customTextRight),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("五行强弱：", style: customTextLeft),
                    Text(controller.detail.value.wuxingqianruo ?? "",
                        style: customTextRight),
                  ],
                ),
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("平衡方式：", style: customTextLeft),
                      Text(
                        controller.detail.value.pinghengfangshi ?? "",
                        style: customTextRight,
                      ),
                    ]),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("使用元素：", style: customTextLeft),
                    Text(controller.detail.value.shiyongyuansu ?? "",
                        style: customTextRight),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("对应颜色：", style: customTextLeft),
                    Text(controller.detail.value.duiyingyanse ?? "",
                        style: customTextRight),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("对应晶石：", style: customTextLeft),
                    Text(controller.detail.value.duiyingjingshi ?? "",
                        style: customTextRight),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
