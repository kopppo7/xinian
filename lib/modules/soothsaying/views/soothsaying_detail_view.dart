import 'package:designer/components/DetailTxt.dart';
import 'package:designer/components/FoldableContent.dart';
import 'package:designer/components/Info.dart';
import 'package:designer/modules/soothsaying/controllers/soothsaying_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:designer/components/LogoImg.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:designer/util/color_util.dart';

class SoothsayingDetailView extends GetView<SoothsayingDetailController> {
  const SoothsayingDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.all(20.w),
        children: [
          const Center(
            child: LogoImg(),
          ),
          SizedBox(height: 22.h),
          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                JhCollapseView(
                    title: '五行力量',
                    content: _testView(),
                    titleStyle:
                        TextStyle(color: ColorUtil.fromHex('#0F8B7D'), fontSize: 18.sp),
                    arrowColor: ColorUtil.fromHex('#0F8B7D')
                    ),
              ],
            ),
          ),
        ],
      ),
    );
  }

}

_testView() {
  return const Column(
    children: [
      DetailTxt(title: '基础信息'),
      DetailTxt(title: '五行八字'),
      Info(title: '日主五行属性'),
      Info(title: '善用神参考'),
      Info(title: '结论'),
    ],
  );
}
