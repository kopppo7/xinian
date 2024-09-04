import 'package:designer/modules/improveLuck/controllers/customer_selection_controller.dart';
import 'package:get/get.dart';

class CustomerSelectionBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CustomerSelectionController>(() => CustomerSelectionController());
  }
}
