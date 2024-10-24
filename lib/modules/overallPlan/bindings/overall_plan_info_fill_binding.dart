import 'package:designer/modules/overallPlan/controllers/overall_plan_info_fill_controller.dart';
import 'package:get/get.dart';

class OverallPlanInfoFillBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OverallPlanInfoFillController>(() => OverallPlanInfoFillController());
  }
}
