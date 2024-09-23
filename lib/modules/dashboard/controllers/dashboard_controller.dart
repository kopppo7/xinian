import 'package:designer/dtos/page.dart';
import 'package:designer/dtos/page_param.dart';
import 'package:designer/models/soothsaying.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  List<Soothsaying> soothsayings = <Soothsaying>[].obs;
  int current = 1;
  bool hasMore = true; // 是否有更多数据

  @override
  void onReady() {
    super.onReady();
    getList(current);
  }

  Future getList(int current, {String? name = ""}) async {
    if (!hasMore) return;

    HttpUtil httpUtil = HttpUtil.getInstance();
    PageParam pageParam = name != ""
    ? PageParam.normal(current: current, data: {"name": name})
    : PageParam.normal(current: current);
    var response = await httpUtil.post('/customerSoothsaying/listPage', data: pageParam);
    if (response != null) {
      Page page = Page.fromJson(response);

      if (page.records == null) {
        hasMore = false; // 没有更多数据
      } else {
        for (var item in page.records!) {
          soothsayings.add(Soothsaying.fromJson(item));
        }
        this.current++;
      }
      update();
    }
  }

  Future refreshList() {
    soothsayings.clear();
    current = 1;
    hasMore = true;
    return getList(current);
  }

  submitSearchName(String name) {
    getList(current, name: name);
  }

  goImproveLuckdetail(Soothsaying soothsaying) {
    Get.toNamed("/improveLuck", arguments: soothsaying);
  }

  goSoothsayingdetail(Soothsaying soothsaying) {
    Get.toNamed('/soothsaying/detail', arguments: {"soothsaying_id": soothsaying.id});
  }
}
