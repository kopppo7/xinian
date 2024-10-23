import 'package:designer/modules/overallPlan/controllers/overall_plan_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OverallPlanView extends GetView<OverallPlanController> {
  const OverallPlanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('OverallPlanView'),
      ),
      body: SafeArea(
        child: Text('OverallPlanViewController'),
      ),
    );
  }
}
