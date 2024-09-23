import 'package:designer/dtos/page.dart';
import 'package:designer/models/soothsaying.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';
import 'package:designer/dtos/page_param.dart';

class CustomerSelectionController extends GetxController {
  final soothsayings = <Soothsaying>[].obs;
  final selectedSoothsaying = const Soothsaying().obs;
  var current = 1.obs;
  var hasMore = true.obs;
  var isLoadingMore = false.obs;

  @override
  void onReady() {
    super.onReady();
    getList(current.value);
  }

  Future getList(int current) async {
    if (!hasMore.value || isLoadingMore.value) return;

    isLoadingMore.value = true;
    HttpUtil httpUtil = HttpUtil.getInstance();
    PageParam pageParam =
        PageParam.normal(current: current, data: {"name": ""});
    var response =
        await httpUtil.post('/customerSoothsaying/listPage', data: pageParam);

    if (response != null) {
      Page page = Page.fromJson(response);

      if (page.records == null || page.records!.isEmpty) {
        hasMore.value = false; // 没有更多数据
        update();
      } else {
        for (var item in page.records!) {
          soothsayings.add(Soothsaying.fromJson(item));
        }
        this.current.value++;
      }
      update();
    }
    isLoadingMore.value = false;
  }

  void selectSoothsaying(Soothsaying soothsaying) {
    selectedSoothsaying(soothsaying);
  }

  Future refreshList() {
    soothsayings.clear();
    current.value = 1;
    hasMore.value = true;
    return getList(current.value);
  }

  // 上拉加载更多
  Future loadMore() async {
    if (hasMore.value) {
      await getList(current.value);
    }
  }
}
