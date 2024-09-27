import 'package:designer/common/app_const.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:designer/util/http_util.dart';
import 'package:event_bus/event_bus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:logger/logger.dart';

EventBus eventBus = EventBus();
class RefreshDashboardEvent {}

Future<void> main() async {
  await GetStorage.init();
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations(
    [
      DeviceOrientation.portraitUp, // 竖屏 Portrait 模式
      DeviceOrientation.portraitDown,
      // DeviceOrientation.landscapeLeft, // 横屏 Landscape 模式
      // DeviceOrientation.landscapeRight,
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
