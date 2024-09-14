import 'package:designer/models/soothsaying.dart';
import 'package:designer/util/http_util.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class SoothsayingController extends GetxController {
  Future add() async {
    HttpUtil httpUtil = HttpUtil.getInstance();
    httpUtil.setAuthToken('Basic YnVlcnl1bl9wYzpidWVyeXVuX3Bj');

    final formData = dio.FormData.fromMap({
      'customer_id': '1',
      'name': 'admin',
      'birthday': '1999-1-1',
      'gender': '0',
    });

    var response = await httpUtil.request(
      '/customerSoothsaying/add',
      options: dio.Options(
        contentType: dio.Headers.formUrlEncodedContentType,
        method: 'post',
      ),
      data: formData,
    );
    if (response != null) {
      Soothsaying soothsayingResult = Soothsaying.fromJson(response);
      EasyLoading.showToast(soothsayingResult.birthday.toString());
    }
  }
}
