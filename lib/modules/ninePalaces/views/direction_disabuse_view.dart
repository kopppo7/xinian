import 'package:designer/components/item_info.dart';
import 'package:designer/modules/ninePalaces/controllers/direction_disabuse_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class DirectionDisabuseView extends GetView<DirectionDisabuseController> {
  const DirectionDisabuseView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(
          () => Text(controller.detail.value.title ?? ""),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 25.h),
            child: Obx(
              () => Info(content: controller.detail.value.content ?? ""),
            ),
          ),
        ),
      ),
    );
  }
}