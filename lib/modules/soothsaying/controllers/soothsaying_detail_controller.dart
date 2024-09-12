import 'package:designer/models/soothsaying_detail.dart';
import 'package:designer/util/http_util.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class SoothsayingDetailController extends GetxController {
  Future getDataByMallId() async {
    HttpUtil httpUtil = HttpUtil.getInstance();
    httpUtil.setAuthToken('Basic YnVlcnl1bl9wYzpidWVyeXVuX3Bj');

    var response = await httpUtil.request(
      '/customerSoothsaying/getDataByMallId',
      options: dio.Options(
        contentType: dio.Headers.formUrlEncodedContentType,
        method: 'post',
      ),
      data: {
        'mall_id': '1',
        'soothsaying_id': '1',
      },
    );

    if (response != null) {
      SoothsayingDetail soothsayingDetailResult =
          SoothsayingDetail.fromJson(response);
      EasyLoading.showToast(soothsayingDetailResult.birthday);
    }
  }
}
