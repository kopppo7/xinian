import 'package:designer/models/soothsaying.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OverallPlanInfoFillController extends GetxController {
  final soothsaying = const Soothsaying().obs;

  var gender = "".obs;
  var birthday = "".obs;
  final DateTime currentDate = DateTime.now();
  TextEditingController nameController = TextEditingController();

  List<String> genderList = ['男', '女'];

  void customerSelection() async {
    var soothsaying = await Get.toNamed(Routes.customerSelection);
    if (soothsaying != null) {
      this.soothsaying.value = soothsaying as Soothsaying;
      gender.value = this.soothsaying.value.gender! == '1' ? '男' : '女';
      birthday.value = this.soothsaying.value.birthday!.substring(0, this.soothsaying.value.birthday!.length - 2);
      nameController.text = this.soothsaying.value.name!;
    }
  }

  void submitForm() {
    Get.toNamed("/improveLuck/detail",
        arguments: {"soothsaying_id": soothsaying.value.id});
  }

  go() {
    Get.toNamed("/improveLuck", arguments: soothsaying);
  }
}
