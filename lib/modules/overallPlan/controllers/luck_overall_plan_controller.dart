import 'package:designer/common/app_const.dart';
import 'package:designer/models/agent.dart';
import 'package:designer/models/chinese_zodiac_luck.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LuckOverallPlanController extends GetxController {
  var detail = const ChineseZodiacLuck().obs;
  final id = "".obs;
  final qrcodeImgUrl = "".obs;

  @override
  void onReady() {
    super.onReady();
    if (Get.arguments != null) {
      var args = Get.arguments as Map;
      detail.value = args['detail'].value;
      id.value = args['id'];
    }
  }

  Future getQrcode() async {
    final box = GetStorage();
    var agent = box.read<Agent>(AppConst.agent);
    if (agent != null) {
      var response = await HttpUtil.getInstance().request(
        'https://testapi.xinian727.cn/api/market/mall-activities/generateWXQRCode',
        queryParameters: {
          "memberId": agent.mallId,
          "flag": id,
        },
      );
      if (response != null) {
        qrcodeImgUrl.value = response['data'];
      }
    }
  }
}
