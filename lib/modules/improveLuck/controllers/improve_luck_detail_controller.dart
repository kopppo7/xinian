import 'package:designer/models/improve_luck.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';

class ImproveLuckDetailController extends GetxController {
  final detail = const ImproveLuck().obs;

  @override
  void onReady() {
    super.onReady();
    getDetail();
  }

  Future getDetail() async {
    var response = await HttpUtil.getInstance().post(
      '/customerSoothsaying/improveLuck',
      data: {
        'luck': '1',
        'soothsaying_id': '1',
      },
    );
    if (response != null) {
      detail.value = ImproveLuck.fromJson(response);
    }
    update();
  }
}
