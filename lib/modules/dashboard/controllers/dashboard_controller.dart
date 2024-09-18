import 'package:designer/dtos/page.dart';
import 'package:designer/models/soothsaying.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  List<Soothsaying> soothsayings = <Soothsaying>[].obs;
  int current = 1;

  @override
  void onReady() {
    super.onReady();
    getList(current);
  }

  Future getList(int current) async {
    HttpUtil httpUtil = HttpUtil.getInstance();

    var response = await httpUtil.post('/customerSoothsaying/list',
        data: {'current': current, 'size': 10});

    if (response != null) {
      Page page = Page.fromJson(response);
      for (var item in page.records) {
        soothsayings.add(Soothsaying.fromJson(item));
      }
    }
  }

  Future refreshList() {
    soothsayings.clear();
    current = 1;
    return getList(current);
  }

  goImproveLuckdetail(int id, String name, String gender, String birthday) {
    var data = {'id': id, "name": name, "gender": gender, "birthday": birthday};

    Soothsaying soothsaying = Soothsaying.fromJson(data);

    Get.toNamed("/improveLuck", arguments: soothsaying);
  }

  goSoothsayingdetail(int id, String name, String gender, String birthday) {
    var data = {
      'customer_id': id,
      "name": name,
      "gender": gender,
      "birthday": birthday
    };
    Get.toNamed('/soothsaying/detail', arguments: data);
  }
}
