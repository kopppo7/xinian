import 'package:designer/models/soothsaying.dart';
import 'package:designer/models/soothsaying_detail.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';

class SoothsayingDetailController extends GetxController {
  final soothsayingDetail = const SoothsayingDetail().obs;
  late final int id;

  @override
  void onReady() {
    super.onReady();
    var data = {
      ...Get.arguments,
      'mall_id': 0,
    };
    id = data['mall_id'];
    getDataByMallId(data);
  }

  Future getDataByMallId(data) async {
    var response = await HttpUtil.getInstance().post(
      '/customerSoothsaying/getDataByMallId',
      data: data,
    );
    if (response != null) {
      soothsayingDetail.value = SoothsayingDetail.fromJson(response);
    }
    update();
  }

  // 提升运势
  goImproveLuckdetail() {
    Soothsaying soothsaying = Soothsaying.fromJson({
      'id': id,
      "name": soothsayingDetail.value.name,
      "gender": soothsayingDetail.value.gender.toString(),
      "birthday": soothsayingDetail.value.birthday
    });

    Get.toNamed("/improveLuck", arguments: soothsaying);
  }
}
