import 'package:designer/models/chinese_zodiac_luck.dart';
import 'package:designer/models/soothsaying.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';

class OverallPlanDetailController extends GetxController {
  final detail = const ChineseZodiacLuck().obs;

  @override
  void onReady() {
    super.onReady();
    getDetail(Get.arguments);
    if (Get.arguments != null) {
      getDetail(Get.arguments);
    }
  }

  Future getDetail(soothsaying) async {
    var response = await HttpUtil.getInstance().post(
      '/app/luck/shengxiao/getLuckShengxiao/${soothsaying.id}',
      data: {},
    );
    if (response != null) {
      detail.value = ChineseZodiacLuck.fromJson(response);
    }
  }

  goDayOverallPlanDetail() {
    Get.toNamed(Routes.luckOverallPlan, arguments: {
      'detail': detail,
      'id': Get.arguments.value.id
    });
  }
}
