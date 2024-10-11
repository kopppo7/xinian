import 'package:designer/modules/mine/controllers/mine_controller.dart';
import 'package:designer/util/update_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MineView extends GetView<MineController> {
  const MineView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 23.w),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 50.w,
                  height: 50.h,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage('asset/images/icons_launcher.jpg'),
                    ),
                  ),
                  margin: EdgeInsets.only(right: 20.w),
                ),
                Obx(() => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(controller.detail.value.name ?? "",
                                style: TextStyle(fontSize: 19.sp, fontWeight: FontWeight.bold, color: Colors.white)),
                            SizedBox(width: 11.w),
                            Text(
                              '代理工号',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: const Color(0xFFF1E8D1),
                              ),
                            ),
                          ],
                        ),
                        Text(
                          '商城ID: ${controller.detail.value.mallId ?? ""}',
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: const Color(0xFF0A847E),
                          ),
                        ),
                      ],
                    )),
                const Spacer(),
                Text(
                  '>',
                  style: TextStyle(fontSize: 20.sp, color: ColorUtil.fromHex('#F1E8D1')),
                ),
              ],
            ),
            Container(
              height: 1.h,
              color: const Color(0xFF405358),
              margin: EdgeInsets.symmetric(vertical: 20.h),
            ),
            row('联系客服', () {}),
            row(
              '修改密码',
              controller.toUpdatePassword,
            ),
            row('检查更新', UpdateUtil.getInstance().checkUpdate),
            row('退出登录', controller.logout),
          ],
        ),
      ),
    );
  }

  Widget row(String title, GestureTapCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 60.h,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 14.sp, color: ColorUtil.fromHex('#F1E8D1')),
            ),
            Text(
              '>',
              style: TextStyle(fontSize: 20.sp, color: ColorUtil.fromHex('#F1E8D1')),
            ),
          ],
        ),
      ),
    );
  }
}
