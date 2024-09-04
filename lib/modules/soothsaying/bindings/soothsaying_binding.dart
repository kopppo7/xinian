import 'package:designer/modules/soothsaying/controllers/soothsaying_controller.dart';
import 'package:get/get.dart';

class SoothsayingBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SoothsayingController>(() => SoothsayingController());
  }
}
