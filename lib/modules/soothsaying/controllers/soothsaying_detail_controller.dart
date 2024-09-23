import 'package:designer/models/soothsaying.dart';
import 'package:designer/models/soothsaying_detail.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';

class SoothsayingDetailController extends GetxController {
  final soothsayingDetail = const SoothsayingDetail().obs;
  // late final int id;
  late final String soothsayingId;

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
    soothsayingId = Get.arguments['soothsaying_id'].toString();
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
      'id': soothsayingId,
      "name": soothsayingDetail.value.name,
      "gender": soothsayingDetail.value.gender.toString() == "男" ? "1" : "0",
      "birthday": formatGoli(soothsayingDetail.value.goli!)
    });

    Get.toNamed("/improveLuck", arguments: soothsaying);
  }

  // 格式化生辰
  formatGoli(String dateString) {
    // 使用正则表达式提取年、月、日和时
    RegExp regExp = RegExp(r'(\d+)年(\d+)月(\d+)日(\d+)时');
    Match? match = regExp.firstMatch(dateString);

    if (match != null) {
      int year = int.parse(match.group(1)!);
      int month = int.parse(match.group(2)!);
      int day = int.parse(match.group(3)!);
      int hour = int.parse(match.group(4)!);
      
      return "$year-$month-$day $hour";
    }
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
