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
          icon: const Icon(Icons.arrow_back_ios, size: 15),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.fromLTRB(40.w, 20.h, 40.w, 100.h),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Separator.sizedBox20,
                  Image(
                    width: 127.w,
                    height: 125.h,
                    image: const AssetImage('asset/images/logo.png'),
                  ),
                  SizedBox(height: 60.h),
                  const TitleView(title: "旧密码"),
                  Separator.sizedBox12,
                  DInput(
                    placeholder: '请输入旧密码',
                    controller: controller.oldPassword,
                    obscureText: true,
                  ),
                  Separator.sizedBox27,
                  const TitleView(title: "新密码"),
                  Separator.sizedBox12,
                  DInput(
                    placeholder: '请输入新密码',
                    controller: controller.newPassword,
                    obscureText: true,
                  ),
                  Separator.sizedBox27,
                  const TitleView(title: "确认密码"),
                  Separator.sizedBox12,
                  DInput(
                    placeholder: '请再次输入新密码',
                    controller: controller.confirmPassword,
                    obscureText: true,
                  ),
                ],
              ),
              SizedBox(height: 131.h),
              DBtn(fristText: '确认修改', onFristTap: controller.confirmUpdate),
            ],
          ),
        ),
      ),
    );
  }
}