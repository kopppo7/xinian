import 'package:designer/common/app_const.dart';
import 'package:designer/components/d_btn.dart';
import 'package:designer/components/d_input.dart';
import 'package:designer/components/item_info_title.dart';
import 'package:designer/components/separator.dart';
import 'package:designer/modules/mine/controllers/update_password_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class UpdatePasswordView extends GetView<UpdatePasswordController> {
  const UpdatePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("我的"),
        titleSpacing: 0,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () {
              Get.back();
            }),
      ),
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: Container(
          padding: AppConst.fillPagePadding,
          child: Column(
            children: [
              Column(
                children: [
                  Image(width: 127.w, height: 125.h, image: const AssetImage('asset/images/logo.png')),
                  Separator.sizedBox45h,
                  TitleView(title: "旧密码", margin: AppConst.fillFirstInputTitleMargin),
                  DInput(placeholder: '请输入旧密码', controller: controller.oldPassword, obscureText: true),
                  const TitleView(title: "新密码"),
                  DInput(placeholder: '请输入新密码', controller: controller.newPassword, obscureText: true),
                  const TitleView(title: "确认密码"),
                  DInput(placeholder: '请再次输入新密码', controller: controller.confirmPassword, obscureText: true),
                ],
              ),
              Separator.sizedBox60h,
              DBtn(width: AppConst.confirmBtnWidth, height: AppConst.confirmBtnHeight, fristText: '确认修改', onFristTap: controller.confirmUpdate),
            ],
          ),
        ),
      ),
    );
  }
}
