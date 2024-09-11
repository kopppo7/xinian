import 'package:designer/components/separator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:designer/util/color_util.dart';

class PersonCard extends StatelessWidget {
  final Map<String, String> personData;

  const PersonCard({super.key, required this.personData});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.fromLTRB(0, 0, 0, 16.h),
      color: ColorUtil.fromHex("#F1E8D1"),
      child: Padding(
          padding: EdgeInsets.fromLTRB(18.w, 17.h, 21.w, 16.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              leftView(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(personData['name'] ?? ''),
                  Separator.sizedBox4,
                  Text(personData['gender'] ?? ''),
                  Separator.sizedBox4,
                  Text(personData['birthday'] ?? ''),
                  Separator.sizedBox4,
                  Text(personData['creatTime'] ?? ''),
                ],
              ),
            ],
          )),
    );
  }
}

leftView() {
  return Row(
    children: [
      Image(
        width: 48.w,
        height: 48.h,
        image: const AssetImage('asset/images/btn_separator_bg.png'),
      ),
      SizedBox(width: 27.w),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('姓名:'),
          Separator.sizedBox4,
          const Text('性别:'),
          Separator.sizedBox4,
          const Text('生辰:'),
          Separator.sizedBox4,
          const Text('测算时间:'),
        ],
      ),
    ],
  );
}
