import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;

class MineController extends GetxController {
  Future updatePassword() async {
    HttpUtil httpUtil = HttpUtil.getInstance();
    httpUtil.setAuthToken('Basic YnVlcnl1bl9wYzpidWVyeXVuX3Bj');

    final formData = dio.FormData.fromMap({
      'old_password': '123456',
      'new_password': '123456',
    });

    var response = await httpUtil.request('/customer/updatePassword',
      options: dio.Options(
        contentType: dio.Headers.formUrlEncodedContentType,
        method: 'post'
      ),
      data: formData,
      queryParameters: {
        'grant_type': 'password'
      }
    );
    if(response != null) {
      // LoginResult loginResult = LoginResult.fromJson(response);
      // EasyLoading.showToast(loginResult.accessToken);
    }

  }
}
