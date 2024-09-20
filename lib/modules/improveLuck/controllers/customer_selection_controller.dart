import 'package:designer/dtos/page.dart';
import 'package:designer/models/soothsaying.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';

class CustomerSelectionController extends GetxController {
  final soothsayings = <Soothsaying>[].obs;
  final selectedSoothsaying = const Soothsaying().obs;

  @override
  void onReady() {
    super.onReady();
    getList();
  }

  Future getList() async {
    var response = await HttpUtil.getInstance().post(
      '/customerSoothsaying/list',
      data: {
        "page": {"current": 0, "size": 0}
      },
    );
    if (response != null) {
      Page page = Page.fromJson(response);
      for (var item in page.records!) {
        soothsayings.add(Soothsaying.fromJson(item));
      }
    }
  }

  void selectSoothsaying(Soothsaying soothsaying) {
    selectedSoothsaying(soothsaying);
  }
}
