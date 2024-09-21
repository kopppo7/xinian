import 'package:designer/models/improve_luck.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';

class ImproveLuckDetailController extends GetxController {
  final detail = const ImproveLuck().obs;

  final String qrcode =
      "https://img.xinian727.cn/picture/591ade6c369c42f299a608292dd2200f-temp1ec44175-fb87-4867-8bc5-8d0bb6ecf922.png";

  @override
  void onReady() {
    super.onReady();

    getDetail(Get.arguments);
    // getShareQRcode(Get.arguments);
  }

  Future getDetail(data) async {
    var response = await HttpUtil.getInstance().post(
      '/customerSoothsaying/improveLuck',
      data: data,
    );
    if (response != null) {
      detail.value = ImproveLuck.fromJson(response);
    }
    update();
  }

  Future getShareQRcode(params) async {}
}
