import 'dart:async';
import 'package:designer/dtos/page.dart';
import 'package:designer/dtos/page_param.dart';
import 'package:designer/main.dart';
import 'package:designer/models/soothsaying.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  List<Soothsaying> soothsayings = <Soothsaying>[].obs;
  int current = 1;
  var hasMore = true.obs; // 是否有更多数据
  StreamSubscription<RefreshDashboardEvent>? _dataChangeSubscription;

  @override
  void onInit() {
    super.onInit();
    _dataChangeSubscription = eventBus.on<RefreshDashboardEvent>().listen((event) {
      refreshList();
    });
  }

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
        this.current++;
      }
      update(['listView']);
    }
  }

  Future refreshList() {
    reset();
    return getList(current);
  }

  Future submitSearchName(String name) {
    reset();
    return getList(current, name: name);
  }

  reset() {
    soothsayings.clear();
    current = 1;
    hasMore.value = true;
  }

  goImproveLuckdetail(Soothsaying soothsaying) {
    Get.toNamed("/improveLuck", arguments: soothsaying);
  }

  goSoothsayingdetail(Soothsaying soothsaying) {
    Get.toNamed('/soothsaying/detail',
        arguments: {"soothsaying_id": soothsaying.id});
  }
}
