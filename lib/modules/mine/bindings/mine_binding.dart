import 'package:designer/modules/mine/controllers/mine_controller.dart';
import 'package:get/get.dart';

class MineBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MineController>(() => MineController());
  }
}
