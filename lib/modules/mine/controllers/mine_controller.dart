import 'package:designer/common/app_const.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class MineController extends GetxController {

  void logout() {
    final box = GetStorage();
    box.remove(AppConst.token);
    Get.offAllNamed(Routes.login);
  }

  void toUpdatePassword() {
    Get.toNamed(Routes.updatePassword);
  }
}
