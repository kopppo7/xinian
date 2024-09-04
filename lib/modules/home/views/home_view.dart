import 'package:designer/modules/home/controllers/home_controller.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetRouterOutlet.builder(builder: (context, delegate, currentRoute) {
      return Scaffold(
        body: GetRouterOutlet(
          initialRoute: Routes.dashboard,
        ),
        bottomNavigationBar: navigationBar(delegate, currentRoute),
      );
    });
  }

  Widget navigationBar(GetDelegate delegate, GetNavConfig? currentRoute) {
    Logger logger = Get.find();
    logger.d(currentRoute?.locationString);
    const routes = [
      Routes.dashboard,
      Routes.mine,
    ];
    int currentIndex = 0;
    if (routes.contains(currentRoute?.locationString)) {
      currentIndex = routes.indexOf(currentRoute!.locationString);
    }
    Image homeIcon = Image.asset(
      'asset/images/home_icon.png',
      width: 21.w,
      height: 21.h,
    );
    Image mineIcon = Image.asset(
      'asset/images/mine_icon.png',
      width: 21.w,
      height: 21.h,
    );
    Image bottomBg = Image.asset(
      'asset/images/bottom_bg.png',
      width: 1.sw,
      height: 70.h,
      fit: BoxFit.fitWidth,
    );
    return Stack(
      children: [
        bottomBg,
        SizedBox(
          height: 70.h,
          child: BottomNavigationBar(
            currentIndex: currentIndex,
            backgroundColor: Colors.transparent,
            selectedIconTheme: IconThemeData(
              color: ColorUtil.fromHex('#FFF1E8D1'),
              size: 21.w,
            ),
            unselectedIconTheme: IconThemeData(
              color: ColorUtil.fromHex('#99F1E8D1'),
              size: 21.w,
            ),
            selectedItemColor: ColorUtil.fromHex('#FFF1E8D1'),
            unselectedItemColor: ColorUtil.fromHex('#99F1E8D1'),
            selectedFontSize: 12.sp,
            unselectedFontSize: 12.sp,
            items: [
              BottomNavigationBarItem(icon: homeIcon, label: '首页'),
              BottomNavigationBarItem(icon: mineIcon, label: '我的'),
            ],
            onTap: (value) {
              delegate.toNamed(routes[value]);
            },
          ),
        ),
      ],
    );
  }
}
