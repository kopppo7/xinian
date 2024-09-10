import 'package:designer/components/CommonInput.dart';
import 'package:designer/components/ImgBtn.dart';
import 'package:designer/components/LogoImg.dart';
import 'package:designer/components/SizedBox12.dart';
import 'package:designer/components/SizedBox20.dart';
import 'package:designer/components/SizedBox27.dart';
import 'package:designer/components/TitleView.dart';
import 'package:designer/modules/login/controllers/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          children: [
            const SizedBox20(),
            Center(
                child: Image(
              width: 100.w,
              height: 33.h,
              image: const AssetImage('asset/images/welcome_login.png'),
            )),
            const SizedBox20(),
            const Center(
              child: LogoImg(),
            ),
            Container(
              padding: EdgeInsets.fromLTRB(40.w, 67.h, 40.w, 0),
              child: const Column(
                children: [
                  TitleView(title: "姓名"),
                  SizedBox12(),
                  CommonInput(hintText: "请输入姓名"),
                  SizedBox27(),
                  TitleView(title: "性别"),
                  SizedBox12(),
                  CommonInput(hintText: "请输入性别"),
                ],
              ),
            )
          ],
        ),
        SizedBox(height: 130.h),
        Container(
          alignment: Alignment.center,
          child: ImgBtn(
            width: 353.w,
            height: 81.h,
            text: "登录",
            onPressed: () {
              print('点击');
            },
          ),
        )
      ],
    );
  }
}
