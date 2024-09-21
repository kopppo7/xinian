import 'package:designer/common/app_const.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:designer/util/http_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;
import 'package:get_storage/get_storage.dart';

class MineController extends GetxController {

  TextEditingController oldPassword = TextEditingController();
  TextEditingController newPassword = TextEditingController();

  Future updatePassword(data) async {
    HttpUtil httpUtil = HttpUtil.getInstance();
    httpUtil.setAuthToken('Basic YnVlcnl1bl9wYzpidWVyeXVuX3Bj');

  // final formData = dio.FormData.fromMap(data);

    var response = await httpUtil.request('/customer-user/updatePassword',
        options: dio.Options(contentType: dio.Headers.formUrlEncodedContentType, method: 'post'),
        data: data,
        queryParameters: {'grant_type': 'password'});
    if (response != null) {
      // LoginResult loginResult = LoginResult.fromJson(response);
      // EasyLoading.showToast(loginResult.accessToken);
    }
  }

  void logout() {
    final box = GetStorage();
    box.remove(AppConst.token);
    Get.offAllNamed(Routes.login);
  }
  
  void confirmUpdate() {
    if(oldPassword.text.isNotEmpty && newPassword.text.isNotEmpty) {
      var data = { 'old_password': oldPassword.text, 'new_password': newPassword.text };
      updatePassword(data);
    } else {
      EasyLoading.showToast("请输入${oldPassword.text.isNotEmpty ? "旧" : oldPassword.text.isNotEmpty ? "新" : ""}密码");
    }
  }
}
