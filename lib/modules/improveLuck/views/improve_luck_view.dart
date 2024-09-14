import 'package:designer/components/check_btn.dart';
import 'package:designer/components/common_input.dart';
import 'package:designer/components/img_btn.dart';
import 'package:designer/components/separator.dart';
import 'package:designer/components/item_info_title.dart';
import 'package:designer/modules/improveLuck/controllers/improve_luck_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ImproveLuckView extends GetView<ImproveLuckController> {
  const ImproveLuckView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.fromLTRB(40.w, 20.h, 40.w, 50.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                const TitleView(title: "姓名"),
                Separator.sizedBox12,
                CommonInput(
                    hintText: "请选择客户",
                    readOnly: true,
                    onTap: () {
                      Get.toNamed('/improveLuck/customerSelection');
                    }),
                Separator.sizedBox27,
                const TitleView(title: "性别"),
                Separator.sizedBox12,
                CommonInput(
                    hintText: "请选择客户",
                    readOnly: true,
                    onTap: () {
                      Get.toNamed('/improveLuck/customerSelection');
                    }),
                Separator.sizedBox27,
                const TitleView(title: "生日阳历"),
                Separator.sizedBox12,
                CommonInput(
                    hintText: "请选择客户",
                    readOnly: true,
                    onTap: () {
                      Get.toNamed('/improveLuck/customerSelection');
                    }),
                Separator.sizedBox27,
                const TitleView(title: "提起"),
                Separator.sizedBox12,
                GridView.count(
                  crossAxisCount: 3,
                  children: const [
                    CheckBtn(text: "财运", checked: false),
                    CheckBtn(text: "事业", checked: false),
                    CheckBtn(text: "爱情", checked: false),
                    CheckBtn(text: "健康", checked: false),
                    CheckBtn(text: "人脉", checked: false),
                    CheckBtn(text: "学业", checked: false),
                    CheckBtn(text: "助孕", checked: false),
                  ],
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.only(bottom: 80.h),
              child: ImgBtn(
                width: 353.w,
                height: 81.h,
                text: "开始提运",
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
