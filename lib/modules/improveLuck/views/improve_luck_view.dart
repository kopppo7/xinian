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
    return Column(
      children: [
        Container(
          padding: EdgeInsets.fromLTRB(40.w, 30.h, 40.w, 0),
          child: Column(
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
              SizedBox(
                height: (170.h).toDouble(), // 告诉flutter高度， 否则不渲染

                child: const FieldSelector(),
              ),
            ],
          ),
        ),
        SizedBox(height: 80.h),
        ImgBtn(
          width: 353.w,
          height: 81.h,
          text: "开始提运",
          onPressed: () {},
        ),
      ],
    );
  }
}

class FieldSelector extends StatefulWidget {
  const FieldSelector({super.key});

  @override
  FieldSelectorState createState() => FieldSelectorState();
}

class FieldSelectorState extends State<FieldSelector> {
  final List<String> fields = ["财运", "事业", "学业", "官运", "人脉", "桃花", "智慧"];
  final List<String> selectedFields = [];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisSpacing: 13.0, //水平子 Widget 之间间距
        mainAxisSpacing: 16.0, //垂直子 Widget 之间间距
        crossAxisCount: 3, //一行的 Widget 数量
        childAspectRatio: 2 / 0.9,
      ),
      itemCount: fields.length,
      itemBuilder: (context, index) {
        final field = fields[index];
        final isSelected = selectedFields.contains(field);

        return GestureDetector(
          onTap: () {
            setState(() {
              if (isSelected) {
                selectedFields.remove(field);
              } else {
                selectedFields.add(field);
              }
            });
          },
          child: Container(
            width: 90.w,
            height: 35.h,
            margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFFD4AC6A) : const Color(0xFFF1E8D1),
              border: Border.all(color: const Color(0xFFD4AC6A)),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Center(
              child: Text(
                field,
                style: TextStyle(
                  color: isSelected ? Colors.white : const Color(0xFFD4AC6A),
                  fontSize: 16,
                  fontWeight: FontWeight.w100,
                  decoration: TextDecoration.none,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
