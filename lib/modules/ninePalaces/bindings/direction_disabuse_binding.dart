import 'package:designer/modules/ninePalaces/controllers/direction_disabuse_controller.dart';
import 'package:get/get.dart';

class DirectionDisabuseBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DirectionDisabuseController>(() => DirectionDisabuseController());
  }
}
