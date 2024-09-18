import 'package:designer/models/improve_luck.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';

class ImproveLuckDetailController extends GetxController {
  final detail = const ImproveLuck().obs;

  @override
  void onReady() {
    super.onReady();
    Map<String, dynamic> arguments = Get.arguments as Map<String, dynamic>;
    getDetail(arguments);
  }

  Future getDetail(data) async {
    var response = await HttpUtil.getInstance().post(
      '/customerSoothsaying/improveLuck',
      data: data,
    );
    if (response != null) {
      detail.value = ImproveLuck.fromJson(response);
    }
    update();
  }
}
