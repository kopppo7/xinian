import 'package:designer/modules/ninePalaces/controllers/house_type_test_controller.dart';
import 'package:get/get.dart';

class HouseTypeTestBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HouseTypeTestController>(() => HouseTypeTestController());
  }
}
