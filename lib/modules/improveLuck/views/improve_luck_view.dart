import 'package:designer/common/app_const.dart';
import 'package:designer/components/check_btn.dart';
import 'package:designer/components/d_btn.dart';
import 'package:designer/components/d_input.dart';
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
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: const Text("运势提升"),
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: Padding(
        padding: AppConst.fillPagePadding,
        child: Column(children: [
          Obx(() {
            String? gender;
            if (controller.soothsaying.value.gender != null) {
              gender = controller.soothsaying.value.gender == "1" ? "男" : "女";
            }
            return Column(
              children: [
                TitleView(title: "姓名", margin: EdgeInsets.only(top: 0.h, bottom: 12.h)),
                GestureDetector(
                  onTap: controller.customerSelection,
                  child: DInput(
                    placeholder: "请选择客户",
                    enabled: false,
                    text: controller.soothsaying.value.name,
                  ),
                ),
                const TitleView(title: "性别"),
                DInput(placeholder: "请选择客户", enabled: false, text: gender),
                const TitleView(title: "生日阳历"),
                DInput(placeholder: "请选择客户", enabled: false, text: controller.soothsaying.value.birthday),
                const TitleView(title: "提运"),
                Wrap(
                  direction: Axis.horizontal,
                  spacing: 10.w,
                  runSpacing: 16.h,
                  children: [
                    CheckBtn(text: "财运", checked: controller.luck.value == 0, onTap: () => controller.checkLuck(0)),
                    CheckBtn(text: "事业", checked: controller.luck.value == 1, onTap: () => controller.checkLuck(1)),
                    CheckBtn(text: "爱情", checked: controller.luck.value == 2, onTap: () => controller.checkLuck(2)),
                    CheckBtn(text: "健康", checked: controller.luck.value == 3, onTap: () => controller.checkLuck(3)),
                    CheckBtn(text: "人脉", checked: controller.luck.value == 4, onTap: () => controller.checkLuck(4)),
                    CheckBtn(text: "学业", checked: controller.luck.value == 5, onTap: () => controller.checkLuck(5)),
                    CheckBtn(text: "助孕", checked: controller.luck.value == 6, onTap: () => controller.checkLuck(6)),
                  ],
                ),
              ],
            );
          }),
          Separator.sizedBox80h,
          DBtn(
              width: AppConst.confirmBtnWidth,
              height: AppConst.confirmBtnHeight,
              isSingle: true,
              fristText: '开始提运',
              onFristTap: controller.submitForm),
        ]),
      ),
    );
  }
}
