import 'package:designer/components/FoldableContent.dart';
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
      body: GridView.count(
        padding: const EdgeInsets.all(20.0),
        crossAxisCount: 1,
        children: [
          const Center(
            child: LogoImg(),
          ),
          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                const Text("data"),
                // FoldableContent()
                JhCollapseView(
                    title: '五行力量',
                    content: _testView(),
                    titleStyle:
                        TextStyle(color: ColorUtil.fromHex('#0F8B7D'), fontSize: 13),
                    arrowColor: ColorUtil.fromHex('#0F8B7D'),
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
  return Container(color: Colors.yellow, height: 100);
}
