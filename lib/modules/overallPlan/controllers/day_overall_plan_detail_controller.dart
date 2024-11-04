import 'package:designer/components/throttle.dart';
import 'package:designer/models/day_chinese_zodiac_luck.dart';
import 'package:designer/util/http_util.dart';
import 'package:designer/util/storage_util.dart';
import 'package:get/get.dart';

class DayOverallPlanDetailController extends GetxController {
  final detail = const DayChineseZodiacLuck().obs;
  final qrcodeImgUrl = "".obs;
  Throttle throttle = Throttle(milliseconds: 1000);

  @override
  void onReady() {
    super.onReady();
    getDetail(Get.arguments);
  }

  Future getDetail(data) async {
    var response = await HttpUtil.getInstance().post(
      '/app/luck/shengxiao/getDayLuckShengxiao/${data.id}',
      data: {},
    );
    if (response != null) {
      detail.value = DayChineseZodiacLuck.fromJson(response);
    }
  }

  Future getQrcode() async {
    var agent = StorageUtil.getAgent();
    var response = await HttpUtil.getInstance().request(
      'https://testapi.xinian727.cn/api/market/mall-activities/generateWXQRCode',
      queryParameters: {
        "memberId": agent.mallId,
        "flag": Get.arguments.id,
      },
    );
    if (response != null) {
      qrcodeImgUrl.value = response['data'];
    }
  }
}
