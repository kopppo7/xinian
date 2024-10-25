import 'dart:async';

import 'package:designer/dtos/page.dart';
import 'package:designer/dtos/page_param.dart';
import 'package:designer/models/soothsaying.dart';
import 'package:designer/modules/fiveElements/controllers/five_elements_controller.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';

class OverallPlanController extends GetxController {
  List<Soothsaying> soothsayings = <Soothsaying>[].obs;
  int current = 1;
  var hasMore = true.obs; // 是否有更多数据
  StreamSubscription<RefreshDashboardEvent>? _dataChangeSubscription;

  @override
  void onClose() {
    _dataChangeSubscription?.cancel();
    _dataChangeSubscription = null;
    super.onClose();
  }
  
  @override
  void onReady() {
    super.onReady();
    getList(current);
  }

  Future getList(int current, {String? name = ""}) async {
    if (!hasMore.value) return;

    HttpUtil httpUtil = HttpUtil.getInstance();
    PageParam pageParam = name != "" ? PageParam.normal(current: current, data: {"name": name}) : PageParam.normal(current: current);
    var response = await httpUtil.post('/customerSoothsaying/listPage', data: pageParam);
    if (response != null) {
      Page page = Page.fromJson(response);

      if (page.records!.isEmpty) {
        hasMore.value = false; // 没有更多数据
      } else {
        soothsayings.addAll(page.records!.map((item) => Soothsaying.fromJson(item)).toList());

        // 检查数据长度决定是否还有更多数据
        if (page.records!.length < page.size) {
          hasMore.value = false;
        }
        this.current++;
      }
      update(['listView']);
    }
  }

  Future refreshList({String? name = ""}) {
    reset();
    return getList(current, name:name);
  }

  reset() {
    soothsayings.clear();
    current = 1;
    hasMore.value = true;
  }

  toOverallPlanInfoFill() {
    Get.toNamed(Routes.overallPlanInfoFill);
  }

  goOverallPlanDetail(Soothsaying soothsaying) {
    Get.toNamed(Routes.overallPlanDetail, arguments: soothsaying);
  }
  goDayOverallPlanDetail(Soothsaying soothsaying) {
    Get.toNamed(Routes.dayOverallPlanDetail, arguments: soothsaying);
  }
}
