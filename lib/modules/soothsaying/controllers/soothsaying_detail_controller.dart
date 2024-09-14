import 'package:designer/models/soothsaying_detail.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';

class SoothsayingDetailController extends GetxController {
  final soothsayingDetail = const SoothsayingDetail().obs;

  @override
  void onReady() {
    super.onReady();
    getDataByMallId();
  }

  Future getDataByMallId() async {
    var response = await HttpUtil.getInstance().post(
      '/customerSoothsaying/getDataByMallId',
      data: {
        'mall_id': '1',
        'soothsaying_id': '1',
      },
    );
    if (response != null) {
      soothsayingDetail.value = SoothsayingDetail.fromJson(response);
    }
    update();
  }

  // 提升运势
  goImproveLuckdetail() {
    Get.toNamed('/improveLuck/detail');
  }
}
