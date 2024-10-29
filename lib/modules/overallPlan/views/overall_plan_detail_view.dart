import 'package:designer/components/analyze_title.dart';
import 'package:designer/components/item_info.dart';
import 'package:designer/modules/overallPlan/controllers/overall_plan_detail_controller.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OverallPlanDetailView extends GetView<OverallPlanDetailController> {
  const OverallPlanDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("生肖运程"),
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
          const AnalyzeTitle(title: "基础信息"),
          _basicView(),
          Obx(
            () => Info(
                title: "生肖运程",
                content: controller.detail.value.content ?? "",
                showBtn: true,
                btnTxt: '运程全案',
                btnClick: () => controller.goDayOverallPlanDetail()),
          ),
        ],
      ),
    );
  }
}

_basicView() {
  var customTextLeft = TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w100);
  var customTextRight = TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w100);
  final controller = Get.find<OverallPlanDetailController>();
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
                    Text("生肖：", style: customTextLeft),
                    Text(
                      controller.detail.value.shengxiao ?? "",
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
