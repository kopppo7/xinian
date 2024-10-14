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
    final box = GetStorage();
    var agent = box.read(AppConst.agent);
    if (agent != null) {
      if (agent is Agent) {
        detail.value = agent;
      } else if (agent is Map<String, dynamic>) {
        detail.value = Agent.fromJson(agent);
      }
    } else {
      var response = await HttpUtil.getInstance().post('/customer-user/getUserInfo');
      if (response != null) {
        detail.value = Agent.fromJson(response);
      }
    }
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
