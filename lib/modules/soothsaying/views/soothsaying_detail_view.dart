import 'package:designer/components/d_btn.dart';
import 'package:designer/components/foldable_content.dart';
import 'package:designer/components/item_info.dart';
import 'package:designer/components/separator.dart';
import 'package:designer/components/analyze_title.dart';
import 'package:designer/modules/soothsaying/controllers/soothsaying_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:designer/components/logo.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:designer/util/color_util.dart';

class SoothsayingDetailView extends GetView<SoothsayingDetailController> {
  const SoothsayingDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    var titleStyle = TextStyle(color: ColorUtil.fromHex('#0F8B7D'), fontSize: 18.sp);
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
                const AnalyzeTitle(title: "基础信息"),
                _basicView(),
                Separator.sizedBox8,
                const AnalyzeTitle(title: "五行八字"),
                _baziView(),
                Separator.sizedBox20,
                JhCollapseView(
                  isFold: true,
                  title: '五行力量',
                  content: _wuxingView(),
                  titleStyle: titleStyle,
                  arrowColor: ColorUtil.fromHex('#0F8B7D'),
                ),
                JhCollapseView(
                  isFold: true,
                  title: '日干人格',
                  content: _riganView(),
                  titleStyle: titleStyle,
                  arrowColor: ColorUtil.fromHex('#0F8B7D'),
                ),
                JhCollapseView(
                  isFold: true,
                  title: '日干论命',
                  content: _lunmingView(),
                  titleStyle: titleStyle,
                  arrowColor: ColorUtil.fromHex('#0F8B7D'),
                ),
                JhCollapseView(
                  isFold: true,
                  title: '综合命盘',
                  content: _synthesisView(),
                  titleStyle: titleStyle,
                  arrowColor: ColorUtil.fromHex('#0F8B7D'),
                ),
              ],
            ),
          ),
          Separator.sizedBox18,
          DBtn(isSingle: true, fristText: '运势提升', onFristTap: controller.goImproveLuckdetail),
        ],
      ),
    );
  }
}

_wuxingView() {
  final controller = Get.find<SoothsayingDetailController>();
  return Obx(() => Column(
        children: [
          Info(title: '日主五行属性', content: controller.soothsayingDetail.value.wuxingliliang?.rizhuwuxing ?? ""),
          Info(title: '善用神参考', content: controller.soothsayingDetail.value.wuxingliliang?.shanyongshencankao ?? ""),
          Info(title: '结论', content: controller.soothsayingDetail.value.wuxingliliang?.jielun ?? ""),
          Separator.sizedBox8,
        ],
      ));
}

_riganView() {
  final controller = Get.find<SoothsayingDetailController>();
  return Obx(() => Column(
        children: [
          Info(title: '日干分析', content: controller.soothsayingDetail.value.riganrenge?.riganfenxi ?? ""),
          Info(title: '日干人格', content: controller.soothsayingDetail.value.riganrenge?.riganrenge ?? ""),
          Info(
              title: controller.soothsayingDetail.value.riganrenge?.ming ?? "",
              content: controller.soothsayingDetail.value.riganrenge?.mingjieguo ?? ""),
          Separator.sizedBox8,
        ],
      ));
}

_lunmingView() {
  final controller = Get.find<SoothsayingDetailController>();
  return Obx(() => Column(
        children: [
          Info(title: '性格解析', content: controller.soothsayingDetail.value.riganlunming?.xinggejiexi ?? ""),
          Info(title: '爱情解析', content: controller.soothsayingDetail.value.riganlunming?.aiqingjiexi ?? ""),
          Info(title: '事业解析', content: controller.soothsayingDetail.value.riganlunming?.shiyejiexi ?? ""),
          Info(title: '财运解析', content: controller.soothsayingDetail.value.riganlunming?.caiyunjiexi ?? ""),
          Info(title: '健康解析', content: controller.soothsayingDetail.value.riganlunming?.jiankangjiexi ?? ""),
          Separator.sizedBox8,
        ],
      ));
}

_synthesisView() {
  final controller = Get.find<SoothsayingDetailController>();
  return Obx(() => Column(
        children: [
          Info(title: '五行之性', content: controller.soothsayingDetail.value.zonghemingpan?.wuxingzhixing ?? ""),
          Info(title: '宜从事行业', content: controller.soothsayingDetail.value.zonghemingpan?.yicongshihangye ?? ""),
          Info(title: '月日时命理', content: controller.soothsayingDetail.value.zonghemingpan?.yuerishimingli.toString() ?? ""),
          Info(title: '生肖个性', content: controller.soothsayingDetail.value.zonghemingpan?.shengxiaogexing ?? ""),
          Info(title: '${DateTime.now().year}年生肖运势', content: controller.soothsayingDetail.value.zonghemingpan?.yunshi ?? ""),
          Separator.sizedBox8,
        ],
      ));
}

_basicView() {
  var customTextLeft = TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w100);
  var customTextRight = TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w100);
  final controller = Get.find<SoothsayingDetailController>();
  return Container(
    alignment: Alignment.topLeft,
    child: Column(
      children: [
        Obx(() => Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13.r),
              color: ColorUtil.fromHex("#F1E8D1"),
            ),
            padding: EdgeInsets.fromLTRB(18.w, 17.h, 21.w, 14.h),
            child: Column(children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("姓名：", style: customTextLeft),
                Text(controller.soothsayingDetail.value.name ?? "",
                    style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("性别：", style: customTextLeft),
                Text(controller.soothsayingDetail.value.gender ?? "",
                    style: customTextRight)
              ]),
              Container(
                alignment: Alignment.topLeft, // 整个Container顶部对齐
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start, // 子组件顶部对齐
                  children: [
                    Text("出生时间：", style: customTextLeft),
                    Expanded(
                      child: Text(
                        controller.soothsayingDetail.value.birthday ?? "",
                        style: customTextRight,
                        textAlign: TextAlign.right,
                        overflow: TextOverflow.visible,
                        softWrap: true,
                      ),
                    ),
                  ],
                ),
              )
            ])))
      ],
    ),
  );
}

_baziView() {
  var customTextLeft = TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w100);
  var customTextRight = TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w100);
  final controller = Get.find<SoothsayingDetailController>();
  return Container(
    alignment: Alignment.topLeft,
    child: Column(
      children: [
        Obx(() => Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13.r),
              color: ColorUtil.fromHex("#F1E8D1"),
            ),
            padding: EdgeInsets.fromLTRB(18.w, 17.h, 21.w, 14.h),
            child: Column(children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("公历：", style: customTextLeft),
                Text(controller.soothsayingDetail.value.goli ?? "",
                    style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("农历：", style: customTextLeft),
                Text(controller.soothsayingDetail.value.lunarCalendar ?? "",
                    style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("八字：", style: customTextLeft),
                Text(controller.soothsayingDetail.value.eightCharacters ?? "",
                    style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("木：", style: customTextLeft),
                Text("${controller.fiveElementsCount['木'] ?? 0}",
                    style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("火：", style: customTextLeft),
                Text("${controller.fiveElementsCount['火'] ?? 0}",
                    style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("土：", style: customTextLeft),
                Text("${controller.fiveElementsCount['土'] ?? 0}",
                    style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("金：", style: customTextLeft),
                Text("${controller.fiveElementsCount['金'] ?? 0}",
                    style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("水：", style: customTextLeft),
                Text("${controller.fiveElementsCount['水'] ?? 0}",
                    style: customTextRight)
              ]),
              Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text("木:", style: customTextLeft), Text("${controller.fiveElementsCount['木'] ?? 0}", style: customTextRight)]),
              Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text("火:", style: customTextLeft), Text("${controller.fiveElementsCount['火'] ?? 0}", style: customTextRight)]),
              Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text("土:", style: customTextLeft), Text("${controller.fiveElementsCount['土'] ?? 0}", style: customTextRight)]),
              Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text("金:", style: customTextLeft), Text("${controller.fiveElementsCount['金'] ?? 0}", style: customTextRight)]),
              Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text("水:", style: customTextLeft), Text("${controller.fiveElementsCount['水'] ?? 0}", style: customTextRight)]),
            ])))
      ],
    ),
  );
}
