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
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            child: const Center(
              child: LogoImg(),
            ),
          ),
          SizedBox(height: 42.h),
          Container(
            child: const DetailTxt(title: "基本命盘"),
          ),
          // SizedBox20(),
          Container(
            child: const Info(title: "运势分析"),
          ),
        ],
      ),
    );
  }
}
