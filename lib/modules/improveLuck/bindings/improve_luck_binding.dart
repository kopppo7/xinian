import 'package:designer/modules/improveLuck/controllers/improve_luck_controller.dart';
import 'package:get/get.dart';

class ImproveLuckBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ImproveLuckController>(() => ImproveLuckController());
  }
}
