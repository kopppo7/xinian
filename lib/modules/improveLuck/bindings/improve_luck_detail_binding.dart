import 'package:designer/modules/improveLuck/controllers/improve_luck_detail_controller.dart';
import 'package:get/get.dart';

class ImproveLuckDetailBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ImproveLuckDetailController>(() => ImproveLuckDetailController());
  }
}
