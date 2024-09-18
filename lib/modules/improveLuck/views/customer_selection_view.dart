import 'package:designer/components/d_btn.dart';
import 'package:designer/components/separator.dart';
import 'package:designer/models/soothsaying.dart';
import 'package:designer/modules/improveLuck/components/person_card.dart';
import 'package:designer/modules/improveLuck/controllers/customer_selection_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomerSelectionView extends GetView<CustomerSelectionController> {
  const CustomerSelectionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
            "客户选择"), //, style: TextStyle(color: ColorUtil.fromHex("#fff"))
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 15), 
          onPressed: () {
            Get.back(); 
          },
        ),
      ),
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
          DBtn(
            isSingle: true,
            fristText: "开始测算",
            onFristTap: () => Get.back<Soothsaying>(
                result: controller.selectedSoothsaying.value),
          ),
          Separator.sizedBox20
        ],
      ),
    );
  }

  ListView list(Soothsaying selectedSoothsaying, List<Soothsaying> soothsayings,
      PersonCardCallback onTap) {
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
