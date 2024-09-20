import 'package:designer/common/app_const.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:logger/logger.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    if (route == Routes.login) {
      return super.redirect(route);
    }
    final box = GetStorage();
    Logger logger = Get.find();
    logger.i('${AppConst.token}:${box.read(AppConst.token)}');
    var token = box.read(AppConst.token);
    if (token != null) {
      return super.redirect(route);
    }
    return const RouteSettings(name: Routes.login);
  }
}
