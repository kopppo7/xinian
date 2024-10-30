import 'package:designer/common/app_const.dart';
import 'package:designer/models/agent.dart';
import 'package:designer/models/day_chinese_zodiac_luck.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class DayOverallPlanDetailController extends GetxController {
  final detail = const DayChineseZodiacLuck().obs;
  final qrcodeImgUrl = "".obs;

  @override
  void onReady() {
    super.onReady();
    getDetail(Get.arguments);
  }

  Future getDetail(data) async {
    var response = await HttpUtil.getInstance().post(
      '/app/luck/shengxiao/getDayLuckShengxiao/${data.value.id}',
      data: {},
    );
    if (response != null) {
      detail.value = DayChineseZodiacLuck.fromJson(response);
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
          "flag": Get.arguments.value.id,
        },
      );
      if (response != null) {
        qrcodeImgUrl.value = response['data'];
      }
    }
  }
}
