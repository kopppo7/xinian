import 'package:designer/common/app_const.dart';
import 'package:designer/dtos/response_wrapper.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:designer/util/http_util.dart';
import 'package:dio/dio.dart';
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
    var response = await httpUtil.request(
      '/customer-user/updatePassword',
      data: data,
      options: Options(method: 'POST'),
    );
    if (response != null) {
      ResponseWrapper responseWrapper = ResponseWrapper.fromJson(response);
      if(responseWrapper.flag){
        EasyLoading.showToast('密码修改成功');
        Get.offAllNamed(Routes.login);
      }
    }
  }

  void logout() {
    final box = GetStorage();
    box.remove(AppConst.token);
    Get.offAllNamed(Routes.login);
  }

  void confirmUpdate() {
    if (oldPassword.text.isNotEmpty && newPassword.text.isNotEmpty) {
      var data = {
        'old_password': oldPassword.text,
        'new_password': newPassword.text
      };
      updatePassword(data);
    } else {
      EasyLoading.showToast(
          "请输入${oldPassword.text.isNotEmpty ? "旧" : oldPassword.text.isNotEmpty ? "新" : ""}密码");
    }
  }
}
