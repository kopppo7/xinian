import 'package:designer/modules/overallPlan/controllers/day_overall_plan_detail_controller.dart';
import 'package:get/get.dart';

class DayOverallPlanDetailBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DayOverallPlanDetailController>(() => DayOverallPlanDetailController());
  }
}
