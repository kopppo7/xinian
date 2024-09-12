import 'package:designer/components/img_btn.dart';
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
              child: ListView.builder(
                itemCount: controller.persons.length,
                itemBuilder: (context, index) {
                  return PersonCard(personData: controller.persons[index]);
                },
              ),
            ),
          ),
          ImgBtn(
            width: 353.w,
            height: 81.h,
            text: "开始测算",
            onPressed: () {  },
          )
        ],
      ),
    );
  }
}