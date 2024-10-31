import 'dart:async';

import 'package:designer/dtos/page.dart';
import 'package:designer/dtos/page_param.dart';
import 'package:designer/models/soothsaying.dart';
import 'package:designer/modules/fiveElements/controllers/five_elements_controller.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';

class OverallPlanController extends GetxController {
  final soothsayings = <Soothsaying>[].obs;
  final current = 1.obs;
  final hasMore = true.obs;
  StreamSubscription<RefreshDashboardEvent>? _dataChangeSubscription;

  @override
  void onClose() {
    _dataChangeSubscription?.cancel();
    super.onClose();
  }

  @override
  void onReady() {
    super.onReady();
    getList(current.value);
  }

  Future getList(int current, {String? name = ""}) async {
    if (!hasMore.value) return;

    HttpUtil httpUtil = HttpUtil.getInstance();
    PageParam pageParam = name != ""
        ? PageParam.normal(current: current, data: {"name": name})
        : PageParam.normal(current: current);
    var response =
        await httpUtil.post('/customerSoothsaying/listPage', data: pageParam);
    if (response != null) {
      Page page = Page.fromJson(response);

      if (page.records!.isEmpty) {
        hasMore.value = false; // 没有更多数据
      } else {
        soothsayings.addAll(
            page.records!.map((item) => Soothsaying.fromJson(item)).toList());

        // 检查数据长度决定是否还有更多数据
        if (page.records!.length < page.size) {
          hasMore.value = false;
        }
        this.current.value++;
      }
    }
  }

  Future<void> refreshList({String? name = ""}) async {
    reset();
    await getList(current.value, name: name);
  }

  void reset() {
    soothsayings.clear();
    current.value = 1;
    hasMore.value = true;
  }

  toOverallPlanInfoFill() async {
    await Get.toNamed(Routes.overallPlanInfoFill);
    refreshList();
  }

  goOverallPlanDetail(Soothsaying soothsaying) {
    Get.toNamed(Routes.overallPlanDetail, arguments: soothsaying);
  }

  goDayOverallPlanDetail(Soothsaying soothsaying) {
    Get.toNamed(Routes.dayOverallPlanDetail, arguments: soothsaying);
  }
}
