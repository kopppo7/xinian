import 'package:designer/components/d_input.dart';
import 'package:designer/components/item_info_title.dart';
import 'package:designer/components/separator.dart';
import 'package:designer/modules/mine/controllers/mine_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tdesign_flutter/tdesign_flutter.dart';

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
                    color: Color(0xFFEFEFEF),
                    shape: BoxShape.circle,
                  ),
                  margin: EdgeInsets.only(right: 20.w),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text('卡卡',
                            style: TextStyle(
                              fontSize: 19.sp,
                              fontWeight: FontWeight.bold,
                            )),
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
                      '商城ID: 232233',
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: const Color(0xFF0A847E),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  '>',
                  style: TextStyle(
                      fontSize: 20.sp, color: ColorUtil.fromHex('#F1E8D1')),
                ),
              ],
            ),
            Container(
              height: 1.h,
              color: const Color(0xFF405358),
              margin: EdgeInsets.symmetric(vertical: 20.h),
            ),
            row('联系客服', () {}),
            // row('修改密码', controller.updatePassword),
            row(
              '修改密码',
              () {
                showGeneralDialog(
                  context: context,
                  pageBuilder: (BuildContext buildContext,
                      Animation<double> animation,
                      Animation<double> secondaryAnimation) {
                    return TDConfirmDialog(
                        title: "修改密码", showCloseButton: true, buttonText: "确认修改", contentWidget: updatePasswordContent(), action: controller.confirmUpdate);
                  },
                );
              },
            ),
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
              style: TextStyle(
                  fontSize: 14.sp, color: ColorUtil.fromHex('#F1E8D1')),
            ),
            Text(
              '>',
              style: TextStyle(
                  fontSize: 20.sp, color: ColorUtil.fromHex('#F1E8D1')),
            ),
          ],
        ),
      ),
    );
  }

  Widget updatePasswordContent() {
    return Column(
      children: [
        const TitleView(title: "旧密码"),
        Separator.sizedBox12,
        DInput(placeholder: '请输入旧密码', controller: controller.oldPassword, obscureText: true),
        Separator.sizedBox27,
        const TitleView(title: "新密码"),
        Separator.sizedBox12,
        DInput(
          placeholder: '请输入新密码',
          controller: controller.newPassword,
          obscureText: true,
        )
      ],
    );
  }
}
