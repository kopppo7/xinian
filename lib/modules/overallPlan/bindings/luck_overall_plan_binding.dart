import 'package:designer/modules/overallPlan/controllers/luck_overall_plan_controller.dart';
import 'package:get/get.dart';

class LuckOverallPlanBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LuckOverallPlanController>(() => LuckOverallPlanController());
  }
}
