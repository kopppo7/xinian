import 'package:designer/common/app_const.dart';
import 'package:designer/components/d_btn.dart';
import 'package:designer/components/d_input.dart';
import 'package:designer/components/separator.dart';
import 'package:designer/components/item_info_title.dart';
import 'package:designer/modules/login/controllers/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppConst.fillPagePadding,
      child: Column(
        children: [
          Column(
            children: [
              Image(width: 100.w, height: 33.h, image: const AssetImage('asset/images/welcome_login.png')),
              Separator.sizedBox20h,
              Image(width: 127.w, height: 125.h, image: const AssetImage('asset/images/logo.png')),
              Separator.sizedBox60h,
              TitleView(title: "用户名", margin: AppConst.fillFirstInputTitleMargin),
              DInput(placeholder: '请输入用户名', controller: controller.usernameController),
              const TitleView(title: "密码"),
              DInput(placeholder: '请输入密码', controller: controller.passwordController, obscureText: true)
            ],
          ),
          Separator.sizedBox130h,
          DBtn(width: AppConst.confirmBtnWidth, height: AppConst.confirmBtnHeight, fristText: '登录', onFristTap: controller.login)
        ],
      ),
    );
  }
}
