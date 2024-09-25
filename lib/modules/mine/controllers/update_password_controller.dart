import 'package:designer/common/app_const.dart';
import 'package:designer/dtos/response_wrapper.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:designer/util/http_util.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class UpdatePasswordController extends GetxController {
  TextEditingController oldPassword = TextEditingController();
  TextEditingController newPassword = TextEditingController();

  // 校验函数
  String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return '密码不能为空'; // 1. 必填
    }
    if (value.length < 8) {
      return '密码长度必须大于8个字符'; // 2. 长度校验
    }
    final regex = RegExp(r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]+$');
    if (!regex.hasMatch(value)) {
      return '密码必须包含字母和数字'; // 3. 英文和数字组合
    }
    return null; // 校验通过返回 null
  }

  Future updatePassword(data) async {
    HttpUtil httpUtil = HttpUtil.getInstance();
    var response = await httpUtil.request(
      '/customer-user/updatePassword',
      data: data,
      options: Options(method: 'POST'),
    );

    if (response != null) {
      ResponseWrapper responseWrapper = ResponseWrapper.fromJson(response);
      if (responseWrapper.flag) {
        EasyLoading.showToast('密码修改成功');
        final box = GetStorage();
        box.remove(AppConst.token);
        Get.offAllNamed(Routes.login);
      }
    }
  }
  
  void confirmUpdate() {
    if (oldPassword.text.isNotEmpty && newPassword.text.isNotEmpty) {
      // 新密码长度
      if (newPassword.text.length >= 8 && newPassword.text.length <= 24) {
        // 新密码包含字母和数字
        final regex = RegExp(r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{8,}$');
        if (regex.hasMatch(newPassword.text)) {
          var data = {
            'old_password': oldPassword.text,
            'new_password': newPassword.text
          };
          updatePassword(data);
        } else {
          EasyLoading.showToast("新密码必须包含字母和数字");
        }
      } else {
        EasyLoading.showToast("新密码字数为8 - 24");
      }
    } else {
      EasyLoading.showToast(
          "请输入${oldPassword.text.isNotEmpty ? "新" : newPassword.text.isNotEmpty ? "旧" : ""}密码");
    }
  }
}
