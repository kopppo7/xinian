import 'package:designer/common/app_const.dart';
import 'package:designer/models/agent.dart';
import 'package:designer/models/improve_luck.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ImproveLuckDetailController extends GetxController {
  final detail = const ImproveLuck().obs;
  final qrcodeImgUrl = "".obs;

  @override
  void onReady() {
    super.onReady();
    getDetail(Get.arguments);
  }

  Future getDetail(data) async {
    var response = await HttpUtil.getInstance().post(
      '/customerSoothsaying/improveLuck',
      data: data,
    );
    if (response != null) {
      detail.value = ImproveLuck.fromJson(response);
    }
  }

  Future getQrcode() async {
    final box = GetStorage();
    var agent = box.read(AppConst.agent);
    if (agent != null) {
      if (agent is Map<String, dynamic>) {
        agent = Agent.fromJson(agent);
      }
      var response = await HttpUtil.getInstance().request(
        'https://testapi.xinian727.cn/api/market/mall-activities/generateWXQRCode',
        queryParameters: {
          "memberId": agent.mallId,
          "flag": Get.arguments["soothsaying_id"],
        },
      );
      if (response != null) {
        qrcodeImgUrl.value = response['data'];
      }
    }
  }
}
