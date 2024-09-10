import 'package:designer/components/CommonInput.dart';
import 'package:designer/components/ImgBtn.dart';
import 'package:designer/components/SizedBox12.dart';
import 'package:designer/components/SizedBox27.dart';
import 'package:designer/components/TitleView.dart';
import 'package:designer/modules/improveLuck/controllers/improve_luck_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:designer/util/color_util.dart';

class ImproveLuckView extends GetView<ImproveLuckController> {
  const ImproveLuckView({super.key});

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
              SizedBox27(),
              TitleView(title: "提起"),
              SizedBox12(),
            ],
          ),
        ),
        SizedBox(
          height: (1000.h).toDouble(), // 这里必须告诉flutter高度， 否则不渲染

          child: const FieldSelector(),
        ),
        SizedBox(height: 80.h),
        ImgBtn(
          width: 353.w,
          height: 81.h,
          text: "开始提运",
          onPressed: () {
            print('点击');
          },
        ),
        
      ],
    );
  }
}

class FieldSelector extends StatefulWidget {
  const FieldSelector({super.key});

  @override
  _FieldSelectorState createState() => _FieldSelectorState();
}

class _FieldSelectorState extends State<FieldSelector> {
  final List<String> fields = ["财运", "事业", "学业", "官运", "人脉", "桃花", "智慧"];
  final List<String> selectedFields = [];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisSpacing: 10.0, //水平子 Widget 之间间距
        mainAxisSpacing: 10.0, //垂直子 Widget 之间间距
        crossAxisCount: 3, //一行的 Widget 数量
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
          // child: SizedBox(
          //   width: 90.w,
          //   height: 35.h,
            child: Container(
              width: 90.w,
              height: 35.h,
              margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFFD4AC6A)
                    : const Color(0xFFF1E8D1),
                border: Border.all(color: const Color(0xFFD4AC6A)),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Center(
                child: Text(
                  field,
                  style: TextStyle(
                    color: isSelected ? Colors.white : const Color(0xFFD4AC6A),
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          // ),
        );
      },
    );
  }
}
