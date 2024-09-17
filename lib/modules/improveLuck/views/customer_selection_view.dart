import 'package:designer/components/img_btn.dart';
import 'package:designer/components/separator.dart';
import 'package:designer/models/soothsaying.dart';
import 'package:designer/modules/improveLuck/components/person_card.dart';
import 'package:designer/modules/improveLuck/controllers/customer_selection_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomerSelectionView extends GetView<CustomerSelectionController> {
  const CustomerSelectionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
              child: Obx(
                () => RefreshIndicator(
                  onRefresh: controller.getList,
                  child: list(
                    controller.selectedSoothsaying.value,
                    controller.soothsayings,
                    controller.selectSoothsaying,
                  ),
                ),
              ),
            ),
          ),
          ImgBtn(
            width: 353.w,
            height: 81.h,
            text: "开始测算",
            onPressed: () => Get.back<Soothsaying>(result: controller.selectedSoothsaying.value),
          )
        ],
      ),
    );
  }

  ListView list(Soothsaying selectedSoothsaying, List<Soothsaying> soothsayings, PersonCardCallback onTap) {
    return ListView.builder(
      itemCount: soothsayings.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            PersonCard(
              soothsayings[index],
              onTap: onTap,
              isChecked: selectedSoothsaying == soothsayings[index],
            ),
            Separator.sizedBox18,
          ],
        );
      },
    );
  }
}
