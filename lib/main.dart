import 'package:designer/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(
    ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return GetMaterialApp(
          getPages: AppPages.routes,
          initialRoute: AppPages.initial,
          defaultTransition: Transition.leftToRight,
          initialBinding: InitialBinding(),
          theme: ThemeData.light().copyWith(
            scaffoldBackgroundColor: Colors.transparent,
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
          builder: EasyLoading.init(),
          onInit: () {
            EasyLoading.instance.displayDuration = const Duration(seconds: 1);
          },
        );
      },
    ),
  );
}

class InitialBinding implements Bindings {
  @override
  Future<void> dependencies() async {
    Get.lazyPut<Logger>(() => Logger());
    SharedPreferences prefs = await SharedPreferences.getInstance();
    Get.put<SharedPreferences>(prefs);
  }
}
