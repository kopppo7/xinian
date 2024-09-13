import 'package:designer/dtos/page.dart';
import 'package:designer/models/soothsaying_detail.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  List<SoothsayingDetail> soothsayingDetails = <SoothsayingDetail>[].obs;
  int current = 1;

  @override
  void onReady() {
    super.onReady();
    getList(current);
  }

  Future getList(int current) async {
    HttpUtil httpUtil = HttpUtil.getInstance();

    var response = await httpUtil.post('/customerSoothsaying/list', data: {'current': current, 'size': 10});

    if (response != null) {
      Page page = Page.fromJson(response);
      if (page.records != null) {
        for (var i = 0; i < page.records!.length; i++) {
          soothsayingDetails.add(SoothsayingDetail.fromJson(page.records![i]));
        }
      }
    }
  }

  Future refreshList() {
    soothsayingDetails.clear();
    current = 1;
    return getList(current);
  }

  goSoothsayingdetail() {
    Get.toNamed('/soothsaying/detail');
  }

  goImproveLuckdetail() {
    Get.toNamed('/improveLuck/detail');
  }
}
