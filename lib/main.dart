import 'package:designer/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

void main() {
  runApp(GetMaterialApp(
    getPages: AppPages.routes,
    initialRoute: AppPages.initial,
    defaultTransition: Transition.leftToRight,
    initialBinding: InitialBinding(),
    builder: EasyLoading.init(),
  ));
}

class InitialBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Logger>(() => Logger());
  }
}
