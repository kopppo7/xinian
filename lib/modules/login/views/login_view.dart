import 'package:designer/components/common_input.dart';
import 'package:designer/components/img_btn.dart';
import 'package:designer/components/logo.dart';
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
    return Column(
      children: [
        Column(
          children: [
            Separator.sizedBox20,
            Center(
                child: Image(
              width: 100.w,
              height: 33.h,
              image: const AssetImage('asset/images/welcome_login.png'),
            )),
            Separator.sizedBox20,
            const Center(
              child: LogoImg(),
            ),
            Container(
              padding: EdgeInsets.fromLTRB(40.w, 67.h, 40.w, 0),
              child: Column(
                children: [
                  const TitleView(title: "姓名"),
                  Separator.sizedBox12,
                  const CommonInput(hintText: "请输入姓名"),
                  Separator.sizedBox27,
                  const TitleView(title: "性别"),
                  Separator.sizedBox12,
                  const CommonInput(hintText: "请输入性别"),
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
