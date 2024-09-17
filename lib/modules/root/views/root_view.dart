import 'package:designer/modules/root/controllers/root_controller.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RootView extends GetView<RootController> {
  const RootView({super.key});

  @override
  Widget build(BuildContext context) {
    EasyLoading.instance.displayDuration = const Duration(seconds: 1);

    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      child: GetRouterOutlet(
        initialRoute: Routes.home,
      ),
    );
  }
}
