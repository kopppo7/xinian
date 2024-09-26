import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:designer/components/d_btn.dart';
import 'package:designer/components/d_input.dart';
import 'package:designer/components/separator.dart';
import 'package:designer/components/item_info_title.dart';
import 'package:designer/modules/soothsaying/controllers/soothsaying_controller.dart';
import 'package:tdesign_flutter/tdesign_flutter.dart';

class SoothsayingView extends GetView<SoothsayingController> {
  const SoothsayingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("五行测算"),
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 15),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.fromLTRB(40.w, 30.h, 40.w, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const TitleView(title: "姓名"),
                  Separator.sizedBox12,
                  DInput(
                      placeholder: '请输入姓名',
                      controller: controller.nameController),
                  Separator.sizedBox27,
                  const TitleView(title: "性别"),
                  Separator.sizedBox12,
                  GestureDetector(
                    onTap: () {
                      TDPicker.showMultiPicker(context, title: '选择性别',
                          onConfirm: (selected) {
                        controller.gender.value =
                            controller.genderList[selected[0]];
                        Navigator.of(context).pop();
                      }, data: [controller.genderList]);
                    },
                    child: Obx(() => DInput(
                        placeholder: "请选择性别",
                        text: controller.gender.value.isEmpty
                            ? null
                            : controller.gender.value,
                        enabled: false)),
                  ),
                  Separator.sizedBox27,
                  const TitleView(title: "生日阳历"),
                  Separator.sizedBox12,
                  GestureDetector(
                    onTap: () {
                      TDPicker.showDatePicker(context, title: '选择时间',
                          onConfirm: (selected) {
                        // 检查小时数，如果小于10，则添加前导0
                        // String formattedHour;
                        // if (selected['hour']! < 10) {
                        //   formattedHour = '0${selected['hour']}';
                        // } else {
                        //   formattedHour = selected['hour'].toString();
                        // }

                        controller.birthday.value =
                            '${selected['year'].toString().padLeft(4, '0')}-'
                            '${selected['month'].toString().padLeft(2, '0')}-'
                            '${selected['day'].toString().padLeft(2, '0')} '
                            '${selected['hour']}';
                            // '$formattedHour';
                        Navigator.of(context).pop();
                      }, useHour: true, dateStart: [
                        1905,
                        01,
                        01
                      ], dateEnd: [
                        controller.currentDate.year,
                        controller.currentDate.month,
                        controller.currentDate.day
                      ], initialDate: [
                        controller.currentDate.year,
                        controller.currentDate.month,
                        controller.currentDate.day
                      ]);
                    },
                    child: Obx(() => DInput(
                        placeholder: "请选择出生时间",
                        text: controller.birthday.value.isEmpty
                            ? null
                            : '${controller.birthday.value}时生',
                        enabled: false)),
                  ),
                ],
              ),
            ),
            SizedBox(height: 200.h),
            DBtn(
              isSingle: true,
              fristText: '开始测算',
              onFristTap: controller.submitForm,
            ),
          ],
        ),
      ),
    );
  }
}
