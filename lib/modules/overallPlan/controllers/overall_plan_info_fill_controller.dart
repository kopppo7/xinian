import 'package:designer/models/soothsaying.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:designer/util/http_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class OverallPlanInfoFillController extends GetxController {
  final soothsaying = const Soothsaying().obs;
  var enabled = true.obs;

  var gender = "".obs;
  var birthday = "".obs;
  final DateTime currentDate = DateTime.now();
  TextEditingController nameController = TextEditingController();

  List<String> genderList = ['男', '女'];

  void customerSelection() async {
    var soothsaying = await Get.toNamed(Routes.customerSelection);
    if (soothsaying != null) {
      enabled.value = false;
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

    String router = type == 0 ? Routes.overallPlanDetail : Routes.dayOverallPlanDetail;

    if(soothsaying.value.id != null) {
      goDetail(router);
    } else {
      var data = {
        "name": nameController.text,
        "gender": gender.value == "女" ? "0" : "1",
        "birthday": birthday.toString()
      };
      add(data, router);
    }
  }

  Future add(data, router) async {
    var response = await HttpUtil.getInstance().post(
      '/customerSoothsaying/add',
      data: data,
    );
    if (response != null) {
      soothsaying.value = Soothsaying.fromJson(response);
      goDetail(router);
    }
  }

  goDetail(String router) {
    Get.toNamed(router,
          arguments: soothsaying.value);
  }
}
