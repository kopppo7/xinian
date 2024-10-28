import 'package:designer/models/soothsaying.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:designer/util/http_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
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
      birthday.value = this
          .soothsaying
          .value
          .birthday!
          .substring(0, this.soothsaying.value.birthday!.length - 2);
      nameController.text = this.soothsaying.value.name!;
    }
  }

  submitForm(int type) {
    // 0 生肖运程 1 日柱生肖
    if (nameController.text.isEmpty ||
        gender.value.isEmpty ||
        birthday.value.isEmpty) {
      EasyLoading.showToast("请填写内容");
      return false;
    }
    var data = {
      "name": nameController.text,
      "gender": gender.value == "女" ? "0" : "1",
      "birthday": birthday.toString()
    };
    add(data,
        type == 0 ? Routes.overallPlanDetail : Routes.dayOverallPlanDetail);
  }

  Future add(data, router) async {
    var response = await HttpUtil.getInstance().post(
      '/customerSoothsaying/add',
      data: data,
    );
    if (response != null) {
      print(response);
      soothsaying.value = Soothsaying.fromJson(response);
      Get.toNamed(router,
          arguments: soothsaying);
    }
  }
}
