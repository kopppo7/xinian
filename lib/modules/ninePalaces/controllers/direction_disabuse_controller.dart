import 'package:designer/models/home_nine_palaces.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';

class DirectionDisabuseController extends GetxController {
  final detail = const HomeNinePalaces().obs;

  @override
  void onReady() {
    super.onReady();
    getDetail(Get.arguments);
  }

  Future getDetail(HomeNinePalaces homeNinePalace) async {
    var response = await HttpUtil.getInstance().post(
      '/app/luck/home/get/${homeNinePalace.id}',
      data: {}
    );
    if(response != null) {
      detail.value = HomeNinePalaces.fromJson(response);
    }
  }

}
