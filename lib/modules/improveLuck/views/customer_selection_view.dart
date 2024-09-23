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
        title: const Text("客户选择"),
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
              child: GetBuilder<CustomerSelectionController>(
                id: 'customerList',
                builder: (controller) => RefreshIndicator(
                  onRefresh: controller.refreshList,
                  child: NotificationListener<ScrollNotification>(
                    onNotification: (ScrollNotification scrollInfo) {
                      if (scrollInfo.metrics.pixels ==
                          scrollInfo.metrics.maxScrollExtent) {
                        controller.loadMore();
                      }
                      return true;
                    },
                    child: ListView.builder(
                      itemCount: controller.soothsayings.length + 1, // +1用于底部显示“没有更多数据了”
                      itemBuilder: (context, index) {
                        if (index == controller.soothsayings.length) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Center(
                              child: Text(
                                controller.hasMore.value
                                    ? "加载中..."
                                    : "没有更多数据了",
                                style: const TextStyle(color: Colors.grey),
                              ),
                            ),
                          );
                        } else {
                          return Column(
                            children: [
                              Obx(() =>PersonCard(
                                controller.soothsayings[index],
                                onTap: controller.selectSoothsaying,
                                isChecked: controller.selectedSoothsaying.value ==
                                    controller.soothsayings[index],
                              )),
                              Separator.sizedBox18,
                            ],
                          );
                        }
                      },
                    ),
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
          Separator.sizedBox20,
        ],
      ),
    );
  }
}