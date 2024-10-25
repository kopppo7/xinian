import 'package:designer/components/item_info.dart';
import 'package:designer/modules/overallPlan/controllers/day_overall_plan_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DayOverallPlanDetailView extends GetView<DayOverallPlanDetailController> {
  const DayOverallPlanDetailView({super.key});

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
                })),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          Obx(() => Info(
                title: "运势展望",
                content: controller.detail.value.content ?? "",
              ))
        ]));
  }
}
