import 'package:designer/modules/ninePalaces/controllers/nine_palaces_controller.dart';
import 'package:get/get.dart';

class NinePalacesBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NinePalacesController>(() => NinePalacesController());
  }
}
