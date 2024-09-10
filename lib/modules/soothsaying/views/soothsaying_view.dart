import 'package:designer/components/CommonInput.dart';
import 'package:designer/components/TitleView.dart';
import 'package:designer/components/ImgBtn.dart';
import 'package:designer/components/SizedBox12.dart';
import 'package:designer/components/SizedBox27.dart';
import 'package:designer/modules/soothsaying/controllers/soothsaying_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:designer/util/color_util.dart';

class SoothsayingView extends GetView<SoothsayingController> {
  const SoothsayingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.fromLTRB(40.w, 30.h, 40.w, 0),
          child: const Column(
            children: [
              TitleView(title: "姓名"),
              SizedBox12(),
              CommonInput(hintText: "请输入姓名"),
              SizedBox27(),
              TitleView(title: "性别"),
              SizedBox12(),
              CommonInput(hintText: "请输入性别"),
              SizedBox27(),
              TitleView(title: "生日阳历"),
              SizedBox12(),
              CommonInput(hintText: "请输入生日阳历"),
            ],
          ),
        ),
        SizedBox(height: 200.h),
        ImgBtn(
          width: 353.w,
          height: 81.h,
          text: "开始测算",
          onPressed: () {
            print('点击');
          },
        )
      ],
    );
  }
}