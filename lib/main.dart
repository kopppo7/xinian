import 'package:designer/routes/app_pages.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

void main() {
  runApp(GetMaterialApp(
    getPages: AppPages.routes,
    initialRoute: AppPages.initial,
    defaultTransition: Transition.leftToRight,
    initialBinding: InitialBinding(),
    builder: EasyLoading.init(),
    onReady: () {
      Get.changeTheme(
        ThemeData.light().copyWith(
          scaffoldBackgroundColor: ColorUtil.fromHex("#FF04181D"),
          appBarTheme: AppBarTheme(
            toolbarHeight: 50.h,
            color: Colors.transparent,
            titleTextStyle: TextStyle(
              color: Colors.white,
              fontSize: 22.sp,
            ),
            iconTheme: IconThemeData(
              color: Colors.white,
              size: 24.h,
            ),
          ),
        ),
      );
    },
  ));
}

class InitialBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Logger>(() => Logger());
  }
}
