import 'package:designer/components/Info.dart';
import 'package:designer/components/LogoImg.dart';
import 'package:designer/components/DetailTxt.dart';
import 'package:designer/components/SizedBox20.dart';
import 'package:designer/modules/improveLuck/controllers/improve_luck_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ImproveLuckDetailView extends GetView<ImproveLuckDetailController> {
  const ImproveLuckDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.count(
        padding: const EdgeInsets.all(20),
        crossAxisCount: 1,
        children: const [
          Center(
            child: LogoImg(),
          ),
          DetailTxt(title: "基本命盘"),
          // SizedBox20(),
          Info(title: "运势分析")
        ],
      ),
    );
  }
}
