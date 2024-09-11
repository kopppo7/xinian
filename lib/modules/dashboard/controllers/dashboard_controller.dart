import 'package:designer/dtos/login_result.dart';
import 'package:designer/util/http_util.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  Future login() async {
    HttpUtil httpUtil = HttpUtil.getInstance();
    httpUtil.setAuthToken('Basic YnVlcnl1bl9wYzpidWVyeXVuX3Bj');

    // final formData = dio.FormData.fromMap({
    //   'admin': 'admin',
    //   'password': 'admin',
    // });

    var response = await httpUtil.request('/oauth/token',
        options: dio.Options(
          contentType: dio.Headers.formUrlEncodedContentType,
          method: 'post',
        ),
        data: {
          'admin': 'admin',
          'password': 'admin',
        },
        queryParameters: {
          'grant_type': 'password',
        });
    if (response != null) {
      LoginResult loginResult = LoginResult.fromJson(response);
      EasyLoading.showToast(loginResult.accessToken);
    }
  }
}
