import 'package:designer/common/app_const.dart';
import 'package:designer/dtos/login_result.dart';
import 'package:designer/models/agent.dart';
import 'package:designer/util/http_util.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController {
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  void login() async {
    var loginParam = {'username': usernameController.text, 'password': passwordController.text};
    HttpUtil httpUtil = HttpUtil.getInstance();
    httpUtil.setAuthToken('Basic YnVlcnl1bl9wYzpidWVyeXVuX3Bj');
    var response = await httpUtil.request(
      '/oauth/token',
      queryParameters: {'grant_type': 'password'},
      data: loginParam,
      options: Options(contentType: Headers.formUrlEncodedContentType, method: 'POST', headers: {'clientId': 'bueryun_supplier'}),
    );
    if (response != null) {
      LoginResult loginResult = LoginResult.fromJson(response);
      httpUtil.setAuthToken('Bearer ${loginResult.accessToken}');
      final box = GetStorage();
      box.write(AppConst.token, loginResult.accessToken);
      getUserInfo();
      Get.toNamed('/');
    }
  }

  Future getUserInfo() async {
    var response = await HttpUtil.getInstance().post('/customer-user/getUserInfo');
    if (response != null) {
      var agent = Agent.fromJson(response);
      final box = GetStorage();
      box.write(AppConst.agent, agent);
    }
  }
}
