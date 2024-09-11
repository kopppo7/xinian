import 'package:designer/components/common_input.dart';
import 'package:designer/components/separator.dart';
import 'package:designer/components/item_info_title.dart';
import 'package:designer/components/img_btn.dart';
import 'package:designer/modules/soothsaying/controllers/soothsaying_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SoothsayingView extends GetView<SoothsayingController> {
  const SoothsayingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.fromLTRB(40.w, 30.h, 40.w, 0),
          child: Column(
            children: [
              const TitleView(title: "姓名"),
              Separator.sizedBox12,
              const CommonInput(hintText: "请输入姓名"),
              Separator.sizedBox27,
              const TitleView(title: "性别"),
              Separator.sizedBox12,
              const CommonInput(hintText: "请输入性别"),
              Separator.sizedBox27,
              const TitleView(title: "生日阳历"),
              Separator.sizedBox12,
              const CommonInput(hintText: "请输入生日阳历"),
            ],
          ),
        ),
        SizedBox(height: 200.h),
        ImgBtn(
          width: 353.w,
          height: 81.h,
          text: "开始测算",
          onPressed: () {  },
        )
      ],
    );
  }
}