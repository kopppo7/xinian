import 'dart:async';

import 'package:designer/common/app_const.dart';
import 'package:designer/common/exception/no_auth_exception.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:designer/util/http_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:logger/logger.dart';

Future<void> main() async {
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();
    FlutterError.onError = (FlutterErrorDetails details) async {
      Zone.current.handleUncaughtError(details.exception, details.stack!);
    };

    await GetStorage.init();
    await SystemChrome.setPreferredOrientations(
      [
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ],
    );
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
              final box = GetStorage();
              var token = box.read(AppConst.token);
              if (token != null) {
                HttpUtil.getInstance().setAuthToken('Bearer $token');
              }
              EasyLoading.instance.displayDuration = const Duration(seconds: 1);
            },
            logWriterCallback: (text, {bool isError = false}) {
              Logger logger = Get.find<Logger>();
              if (isError) {
                logger.e(text);
              } else {
                logger.i(text);
              }
            },
          );
        },
      ),
    );
  }, (error, stack) {
    // 全局异常处理
    if (error is NoAuthException) {
      GetStorage().remove(AppConst.token);
      Get.offAllNamed(Routes.login);
    } else {
      Logger logger = Get.find<Logger>();
      logger.e(error.toString(), error: error, stackTrace: stack);
    }
  });
}

class InitialBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<Logger>(Logger(
      printer: PrettyPrinter(
        methodCount: 0,
      ),
    ));
  }
}
