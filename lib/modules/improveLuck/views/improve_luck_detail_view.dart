import 'package:designer/components/item_info.dart';
import 'package:designer/components/logo.dart';
import 'package:designer/components/analyze_title.dart';
import 'package:designer/modules/improveLuck/controllers/improve_luck_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:designer/util/color_util.dart';

class ImproveLuckDetailView extends GetView<ImproveLuckDetailController> {
  const ImproveLuckDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    String content = '''选择高品质黄水晶:黄水晶在五行中属士，对于你这个五行水旺土旺缺木的人来说，是一种非常适合的招财宝石。选择颜色鲜艳、透明度高、无瑕疵的黄水晶，其能量更加强大。
佩戴方式:
可以选择佩戴黄水晶手链、项链或戒指。手链佩戴在左手，据说左手进财，可以更好地接收黄水晶的财运能量。项链可以佩戴在靠近心脏的位置，增强心灵的感应。戒指则可以根据个人喜好选择佩戴在不同的手指上，每个手指都有不同的寓意和能量。''';

    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Center(
            child: LogoImg(),
          ),
          SizedBox(height: 42.h),
          const AnalyzeTitle(title: "基本命盘"),
          basicView(),
          Info(title: "运势分析", isShare: true, content: content),
        ],
      ),
    );
  }
}

basicView() {
  var customTextLeft = TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w100);
  var customTextRight = TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w100);
  return Container(
    alignment: Alignment.topLeft,
    child: Column(
      children: [
        Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13.r),
              color: ColorUtil.fromHex("#F1E8D1"),
            ),
            padding: EdgeInsets.fromLTRB(18.w, 17.h, 21.w, 14.h),
            child: Column(children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("姓名:", style: customTextLeft),
                Text("张宇", style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("性别:", style: customTextLeft),
                Text("女", style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("出生时间:", style: customTextLeft),
                Text("农历1987年4月15日西时生", style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("八字:", style: customTextLeft),
                Text("丁卯甲辰甲申癸本", style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("自身五行:", style: customTextLeft),
                Text("木", style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("自身五行:", style: customTextLeft),
                Text("木", style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("五行强弱:", style: customTextLeft),
                Text("木弱", style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("平衡方式:", style: customTextLeft),
                Text("生:水补:木", style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("对应颜色:", style: customTextLeft),
                Text("黑 色/蓝色 青色/绿色", style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("对应晶石:", style: customTextLeft),
                Text("黑骨干、碧玉", style: customTextRight)
              ]),
            ]))
      ],
    ),
  );
}
