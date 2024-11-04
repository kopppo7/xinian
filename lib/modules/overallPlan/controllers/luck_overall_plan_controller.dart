import 'package:designer/components/throttle.dart';
import 'package:designer/models/chinese_zodiac_luck.dart';
import 'package:designer/util/http_util.dart';
import 'package:designer/util/storage_util.dart';
import 'package:get/get.dart';

class LuckOverallPlanController extends GetxController {
  var detail = const ChineseZodiacLuck().obs;
  final id = "".obs;
  final qrcodeImgUrl = "".obs;
  Throttle throttle = Throttle(milliseconds: 1000);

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
    var agent = StorageUtil.getAgent();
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
