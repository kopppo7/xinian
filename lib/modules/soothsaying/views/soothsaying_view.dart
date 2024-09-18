import 'package:designer/components/d_btn.dart';
import 'package:designer/components/separator.dart';
import 'package:designer/components/item_info_title.dart';
import 'package:designer/modules/soothsaying/controllers/soothsaying_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SoothsayingView extends GetView<SoothsayingController> {
  const SoothsayingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text(
              "五行测算"), //, style: TextStyle(color: ColorUtil.fromHex("#fff"))
          titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 15), 
          onPressed: () {
            Get.back(); 
          },
        ),
        ),
        
        body: Column(
          children: [
            Container(
              padding: EdgeInsets.fromLTRB(40.w, 30.h, 40.w, 0),
              child: Form(
                  key: controller.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const TitleView(title: "姓名"),
                      Separator.sizedBox12,
                      TextFormField(
                        decoration: controller.inputStyle,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return '请输入姓名';
                          }
                          return null;
                        },
                        onSaved: (value) => controller.name = value!,
                      ),
                      Separator.sizedBox27,
                      const TitleView(title: "性别"),
                      Separator.sizedBox12,
                      TextFormField(
                        decoration: controller.inputStyle,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return '请输入性别';
                          }
                          return null;
                        },
                        onSaved: (value) => controller.gender = value!,
                      ),
                      Separator.sizedBox27,
                      const TitleView(title: "生日阳历"),
                      Separator.sizedBox12,
                      TextFormField(
                        decoration: controller.inputStyle,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return '请输入生日阳历';
                          }
                          return null;
                        },
                        
                        onSaved: (value) => controller.birthday = value!,
                        // onSaved: (value) =>
                            // controller.birthday = DateFormat('yyyy-MM-dd').parse(value),
                      ),
                    ],
                  )),
            ),
            SizedBox(height: 200.h),
            DBtn(
                isSingle: true,
                fristText: '运势结果',
                onFristTap: controller.submitForm),
          ],
        ));
  }
}
