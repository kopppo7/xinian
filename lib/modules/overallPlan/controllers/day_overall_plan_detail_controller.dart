import 'package:designer/models/day_chinese_zodiac_luck.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';

class DayOverallPlanDetailController extends GetxController {
  final detail = const DayChineseZodiacLuck().obs;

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
}
