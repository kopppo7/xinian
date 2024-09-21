import 'package:designer/models/soothsaying.dart';
import 'package:designer/models/soothsaying_detail.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';

class SoothsayingDetailController extends GetxController {
  final soothsayingDetail = const SoothsayingDetail().obs;
  // late final int id;
  late final String soothsaying_id;

  // 新增的变量用于存储五行计数结果
  var fiveElementsCount = <String, int>{
    "金": 0,
    "木": 0,
    "水": 0,
    "火": 0,
    "土": 0,
  }.obs;

  @override
  void onReady() {
    super.onReady();
    soothsaying_id = Get.arguments['soothsaying_id'].toString();
    var data = {
      ...Get.arguments,
      // "soothsaying_id": 1,
      'mall_id': 0,
    };
    // id = data['mall_id'];
    getDataByMallId(data);
  }

  Future getDataByMallId(data) async {
    var response = await HttpUtil.getInstance().post(
      '/customerSoothsaying/getDataByMallId',
      data: data,
    );
    if (response != null) {
      soothsayingDetail.value = SoothsayingDetail.fromJson(response);

      if (soothsayingDetail.value.fiveElements != null) {
        // 计算五行出现的次数
        var count =
            calculateFiveElementsCount(soothsayingDetail.value.fiveElements!);
        fiveElementsCount.value = count; // 将计数结果保存到变量
      }
    }
    update();
  }

  // 提升运势
  goImproveLuckdetail() {
    Soothsaying soothsaying = Soothsaying.fromJson({
      'id': soothsaying_id,
      "name": soothsayingDetail.value.name,
      "gender": soothsayingDetail.value.gender.toString(),
      "birthday": soothsayingDetail.value.birthday
    });

    Get.toNamed("/improveLuck", arguments: soothsaying);
  }

  // 统计五行次数的方法
  Map<String, int> calculateFiveElementsCount(String fiveElements) {
    Map<String, int> count = {
      "金": 0,
      "木": 0,
      "水": 0,
      "火": 0,
      "土": 0,
    };

    for (var element in fiveElements.split('')) {
      if (count.containsKey(element)) {
        count[element] = count[element]! + 1;
      }
    }
    return count;
  }
}
