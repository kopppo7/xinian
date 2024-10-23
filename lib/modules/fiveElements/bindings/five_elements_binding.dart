import 'package:designer/modules/fiveElements/controllers/five_elements_controller.dart';
import 'package:get/get.dart';

class FiveElementsBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FiveElementsController>(() => FiveElementsController());
  }
}
