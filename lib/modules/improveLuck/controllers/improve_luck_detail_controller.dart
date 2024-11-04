import 'package:designer/components/throttle.dart';
import 'package:designer/models/improve_luck.dart';
import 'package:designer/util/http_util.dart';
import 'package:designer/util/storage_util.dart';
import 'package:get/get.dart';

class ImproveLuckDetailController extends GetxController {
  final detail = const ImproveLuck().obs;
  final qrcodeImgUrl = "".obs;
  Throttle throttle = Throttle(milliseconds: 1000);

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
    var agent = StorageUtil.getAgent();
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
