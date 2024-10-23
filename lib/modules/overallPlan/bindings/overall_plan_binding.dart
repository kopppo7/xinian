import 'package:designer/modules/overallPlan/controllers/overall_plan_controller.dart';
import 'package:get/get.dart';

class OverallPlanBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OverallPlanController>(() => OverallPlanController());
  }
}
