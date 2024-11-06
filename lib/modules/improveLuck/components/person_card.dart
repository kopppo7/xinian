import 'package:designer/components/separator.dart';
import 'package:designer/models/soothsaying.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:designer/util/color_util.dart';

typedef PersonCardCallback = void Function(Soothsaying soothsaying);

class PersonCard extends StatelessWidget {
  final Soothsaying soothsaying;
  final PersonCardCallback? onTap;
  final bool isChecked;
  final String? type;

  const PersonCard(this.soothsaying, {super.key, this.onTap, this.isChecked = false, this.type});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap?.call(soothsaying),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: isChecked ? ColorUtil.fromHex("#FF43BAB9") : ColorUtil.fromHex("#FFF1E8D1"), width: 2.h),
          borderRadius: BorderRadius.circular(13.r),
          color: ColorUtil.fromHex("#FFF1E8D1"),
        ),
        padding: EdgeInsets.symmetric(vertical: 17.h, horizontal: 20.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            leftView(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(soothsaying.name ?? ''),
                Separator.sizedBox4h,
                Text(soothsaying.gender == '1' ? '男' : '女'),
                Separator.sizedBox4h,
                Text(soothsaying.birthday ?? ''),
                if (type != "overallPlan") ...[
                  Separator.sizedBox4h,
                  Text(soothsaying.createTime ?? ''),
                ]
              ],
            ),
          ],
        ),
      ),
    );
  }

  leftView() {
    return Row(
      children: [
        Image(width: 48.w, height: 48.h, image: const AssetImage('asset/images/choose_person_icon.png')),
        Separator.sizedBox27w,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('姓名:'),
            Separator.sizedBox4h,
            const Text('性别:'),
            Separator.sizedBox4h,
            const Text('生辰:'),
            if (type != "overallPlan") ...[
              Separator.sizedBox4h,
              const Text('测算时间:'),
            ]
          ],
        ),
      ],
    );
  }
}
