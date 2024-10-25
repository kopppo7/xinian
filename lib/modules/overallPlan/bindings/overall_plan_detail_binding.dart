import 'package:designer/modules/overallPlan/controllers/overall_plan_detail_controller.dart';
import 'package:get/get.dart';

class OverallPlanDetailBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OverallPlanDetailController>(() => OverallPlanDetailController());
  }
}
