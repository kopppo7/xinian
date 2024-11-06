import 'package:designer/dtos/page.dart';
import 'package:designer/models/soothsaying.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';
import 'package:designer/dtos/page_param.dart';

class CustomerSelectionController extends GetxController {
  var soothsayings = <Soothsaying>[].obs;
  var selectedSoothsaying = const Soothsaying().obs;
  var current = 1.obs;
  var hasMore = true.obs;
  var isLoadingMore = false.obs;
  var type = "improveLuck".obs;

  @override
  void onReady() {
    super.onReady();
    getList(current.value);
    if (Get.arguments != null) {
      type.value = Get.arguments['type'];
    }
  }

  Future getList(int current) async {
    if (!hasMore.value || isLoadingMore.value) return;

    isLoadingMore.value = true;
    HttpUtil httpUtil = HttpUtil.getInstance();
    PageParam pageParam = PageParam.normal(current: current, data: {"name": ""});
    var response = await httpUtil.post('/customerSoothsaying/listPage', data: pageParam);

    if (response != null) {
      Page page = Page.fromJson(response);

      if (page.records == null || page.records!.isEmpty) {
        hasMore.value = false; // 没有更多数据
      } else {
        soothsayings.addAll(page.records!.map((item) => Soothsaying.fromJson(item)).toList());

        // 检查数据长度决定是否还有更多数据
        if (page.records!.length < page.size) {
          hasMore.value = false;
        }
        this.current.value++;
      }
      // 列表数据加载后更新 UI
      update(['customerList']);
    }
    isLoadingMore.value = false;
  }

  void selectSoothsaying(Soothsaying soothsaying) {
    selectedSoothsaying(soothsaying);
  }

  Future refreshList() async {
    soothsayings.clear();
    current.value = 1;
    hasMore.value = true;
    await getList(current.value);
  }

  Future loadMore() async {
    if (hasMore.value) {
      await getList(current.value);
    }
  }
}
