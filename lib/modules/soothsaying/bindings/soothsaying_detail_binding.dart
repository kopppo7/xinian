import 'package:designer/modules/soothsaying/controllers/soothsaying_detail_controller.dart';
import 'package:get/get.dart';

class SoothsayingDetailBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SoothsayingDetailController>(() => SoothsayingDetailController());
  }
}
