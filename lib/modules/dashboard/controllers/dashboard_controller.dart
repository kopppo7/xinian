import 'package:designer/dtos/login_result.dart';
import 'package:designer/models/improve_luck.dart';
import 'package:designer/util/http_util.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

class DashboardController extends GetxController {
  Logger logger = Logger(
      printer: PrettyPrinter(
    methodCount: 0,
  ));

  List list = [];
  @override
  void onReady() {
    print('onReady called');
    super.onReady();
    getList();
  }

  Future getList() async {
    HttpUtil httpUtil = HttpUtil.getInstance();
    httpUtil.setAuthToken('Basic YnVlcnl1bl9wYzpidWVyeXVuX3Bj');

    var response = await httpUtil.request('/customerSoothsaying/list',
        options: dio.Options(
          contentType: dio.Headers.formUrlEncodedContentType,
          method: 'post',
        ),
        data: {
          'current': '1',
          'size': '10',
        });

    if (response != null) {
      ImproveLuck personResult = ImproveLuck.fromJson(response);
      // logger.e("请求：$personResult");
      EasyLoading.showToast(personResult.bazi);
    }
  }

  goSoothsayingdetail() {
    Get.toNamed('/soothsaying/detail');
  }

  goImproveLuckdetail() {
    Get.toNamed('/improveLuck/detail');
  }
}
