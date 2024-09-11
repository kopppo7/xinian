import 'package:designer/components/foldable_content.dart';
import 'package:designer/components/img_btn.dart';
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
    var titleStyle =
        TextStyle(color: ColorUtil.fromHex('#0F8B7D'), fontSize: 18.sp);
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
                    content: _wuxingView(),
                    titleStyle: titleStyle,
                    arrowColor: ColorUtil.fromHex('#0F8B7D')),
                JhCollapseView(
                    title: '日干人格',
                    content: _riganView(),
                    titleStyle: titleStyle,
                    arrowColor: ColorUtil.fromHex('#0F8B7D')),
                JhCollapseView(
                    title: '日干论命',
                    content: Container(),
                    titleStyle: titleStyle,
                    arrowColor: ColorUtil.fromHex('#0F8B7D')),
                JhCollapseView(
                    title: '综合命盘',
                    content: Container(),
                    titleStyle: titleStyle,
                    arrowColor: ColorUtil.fromHex('#0F8B7D')),
              ],
            ),
          ),
          ImgBtn(
            width: 353.w,
            height: 81.h,
            text: "运势提升",
            onPressed: () {  },
          ),
        ],
      ),
    );
  }
}

_wuxingView() {
  String rzwxsxContent = '''八字日主天于为煲，月令为米
炎为附水，万时下逆行，本处于长生十二名“赛”位''';
  String sysckContent = '''水、金''';
  String conclusionContent = '''本命属纹，创详金的。五行水死士所跟术日主天干 为：水，生于夏事。''';
  return Column(
    children: [
      const AnalyzeTitle(title: "基础信息"),
      _basicView(),
      Separator.sizedBox8,
      const AnalyzeTitle(title: "五行八字"),
      _baziView(),
      Info(title: '日主五行属性', content: rzwxsxContent),
      Info(title: '善用神参考', content: sysckContent),
      Info(title: '结论', content: conclusionContent),
    ],
  );
}

_riganView() {
  String rgfxContent = '''关水为用露之水，资生于树林之中，有湖养万物的性训，他们阴沉静弱，議虚通
供，内效多思，善于协调准物，有感性碗和的特点，给人灵活和谐的感觉。同时，他们为人处事低调，外在不亢不辈，环境适应能力特别强，晓得跳遇而安，迎合事物变化，耐性很好。又善于周全，面面供到，聚务意识高；心思细腻，善解人意而乐于斯人，不过水的人容易见异思迁，随波逐流，受外界的影响而改变自身的立场，遇事怕联烦而易妥协，又漂浮不定，举止轻浮，优柔寡断，多愁善感。
总的来说：日主资水的人平静、柔和、内向、勤效力行，然面爱好薯腰。往重原
5、不务实际，故内心常着不平，并时有破坏性，有重情识，嘉牛角尖。''';
  String rqrgContent = '''阴葵水—贵间者
生辰八字日于为癸水的人，特性温版和
階，心地善良。刚烈而美勇，具活路的直觉，厘性又多愁善感，情绪简单动摇。期望得到別人的庇护，需求安全惑。白我维护力强，不喜爱权威。工作上爾爱助人，懂得方案将来的开展，不管从事何种伴业，都能一心一意地投入，当一旦树登决心时，便会成为忠波而具承诺的人。喜爱引发对他多作鼓呦，合适从事教师、服务净工作。
葵水女命
癸水日主的女性大智著憑，在意的地方非存飛明，不在意的地方糊涂不请，有时候聪明反被职明误，也容易没主现，对身边人依赖性比较高，心善，但容易费力不讨好。''';
  return Column(
    children: [
      const AnalyzeTitle(title: "基础信息"),
      _basicView(),
      Info(title: '日干分析', content: rgfxContent),
      Info(title: '日千人格', content: rqrgContent),
    ],
  );
}

_basicView() {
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
              ])
            ]))
      ],
    ),
  );
}

_baziView() {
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
                Text("共历:", style: customTextLeft),
                Text("1992年8月5日1点", style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("农历:", style: customTextLeft),
                Text("农历1987年4月15日西时生", style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("八字:", style: customTextLeft),
                Text("丁卯甲辰甲申癸本", style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("木:", style: customTextLeft),
                Text("0", style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("火:", style: customTextLeft),
                Text("1", style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("土:", style: customTextLeft),
                Text("4", style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("金:", style: customTextLeft),
                Text("5", style: customTextRight)
              ]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text("水:", style: customTextLeft),
                Text("7", style: customTextRight)
              ])
            ]))
      ],
    ),
  );
}
