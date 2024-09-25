import 'package:designer/modules/mine/controllers/update_password_controller.dart';
import 'package:get/get.dart';

class UpdatePasswordBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UpdatePasswordController>(() => UpdatePasswordController());
  }
}
