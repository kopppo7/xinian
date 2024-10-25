import 'package:designer/components/item_info.dart';
import 'package:designer/modules/overallPlan/controllers/overall_plan_detail_controller.dart';
import 'package:flutter/material.dart';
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
                })),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          Obx(
            () => Info(
                title: "生肖运程",
                content: controller.detail.value.content ?? ""),
          )
        ]));
  }
}
