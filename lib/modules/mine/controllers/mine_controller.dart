import 'package:designer/common/app_const.dart';
import 'package:designer/models/agent.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class MineController extends GetxController {
  final detail = const Agent().obs;

  @override
  void onReady() {
    super.onReady();
    getDetail();
  }

  Future getDetail() async {
    var response = await HttpUtil.getInstance().post(
      '/customer-user/getUserInfo',
      data: {},
    );
    if (response != null) {
      detail.value = Agent.fromJson(response);
    }
    update();
  }

  void logout() {
    final box = GetStorage();
    box.remove(AppConst.token);
    Get.offAllNamed(Routes.login);
  }

  void toUpdatePassword() {
    Get.toNamed(Routes.updatePassword);
  }
}
