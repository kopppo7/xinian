import 'package:designer/components/d_btn.dart';
import 'package:designer/components/d_input.dart';
import 'package:designer/components/separator.dart';
import 'package:designer/components/item_info_title.dart';
import 'package:designer/modules/overallPlan/controllers/overall_plan_info_fill_controller.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tdesign_flutter/tdesign_flutter.dart';

class OverallPlanInfoFillView extends GetView<OverallPlanInfoFillController> {
  const OverallPlanInfoFillView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text("运势全案"),
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 15),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Obx(
            () {
              // ignore: unused_local_variable
              String? gender;
              if (controller.soothsaying.value.gender != null) {
                gender = controller.soothsaying.value.gender == "1" ? "男" : "女";
              }
              return Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40.0, vertical: 30.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const TitleView(title: "姓名"),
                        Separator.sizedBox12,
                        DInput(
                            placeholder: '请输入姓名',
                            enabled: controller.enabled.value,
                            suffixView: GestureDetector(
                              onTap: controller.customerSelection,
                              child: Icon(Icons.search,
                                  color: ColorUtil.fromHex('#B3840B'),
                                  size: 20),
                            ),
                            controller: controller.nameController),
                        Separator.sizedBox27,
                        const TitleView(title: "性别"),
                        Separator.sizedBox12,
                        GestureDetector(
                          onTap: controller.enabled.value ? () {
                              TDPicker.showMultiPicker(context, title: '选择性别',
                                  onConfirm: (selected) {
                                controller.gender.value =
                                    controller.genderList[selected[0]];
                                Navigator.of(context).pop();
                              }, data: [controller.genderList]);
                          } : null,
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
                          onTap: controller.enabled.value ? () {
                            TDPicker.showDatePicker(
                              context,
                              title: '选择时间',
                              onConfirm: (selected) {
                                // 检查小时数，如果小于10，则添加前导0
                                String formattedHour;
                                if (selected['hour']! < 10) {
                                  formattedHour = '0${selected['hour']}';
                                } else {
                                  formattedHour = selected['hour'].toString();
                                }

                                controller.birthday.value =
                                    '${selected['year'].toString().padLeft(4, '0')}-'
                                    '${selected['month'].toString().padLeft(2, '0')}-'
                                    '${selected['day'].toString().padLeft(2, '0')} '
                                    '$formattedHour';
                                Navigator.of(context).pop();
                              },
                              useHour: true,
                              dateStart: [
                                1905,
                                01,
                                01,
                              ],
                              dateEnd: [
                                controller.currentDate.year,
                                controller.currentDate.month,
                                controller.currentDate.day,
                              ],
                              initialDate: [
                                controller.currentDate.year,
                                controller.currentDate.month,
                                controller.currentDate.day,
                              ],
                            );
                          } : null,
                          child: Obx(
                            () => DInput(
                              placeholder: "请选择出生时间",
                              text: controller.birthday.value.isEmpty
                                  ? null
                                  : '${controller.birthday.value}时生',
                              enabled: false,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 200.h),
                  DBtn(
                    width: 295.w,
                    height: 60.h,
                    isSingle: false,
                    fristText: '生肖运程',
                    onFristTap: () => controller.submitForm(0),
                    secondText: '日柱生肖',
                    onSecondTap: () => controller.submitForm(1),
                  ),
                ],
              );
            },
          )
        ],
      ),
    );
  }
}
