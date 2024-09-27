import 'package:designer/util/http_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:designer/main.dart';


class SoothsayingController extends GetxController {
  final formKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();

  var gender = "".obs;
  var birthday = "".obs;
  final DateTime currentDate = DateTime.now();


  List<String> genderList = ['男', '女'];

  Future add(data) async {
    var response = await HttpUtil.getInstance().post(
      '/customerSoothsaying/add',
      data: data,
    );
    if (response != null) {
      eventBus.fire(RefreshDashboardEvent());
      Get.toNamed("/soothsaying/detail", arguments: {"soothsaying_id": int.parse(response['id'])});
    }
  }

  submitForm() {
    if (nameController.text.isEmpty || gender.value.isEmpty || birthday.value.isEmpty) {
      EasyLoading.showToast("请填写内容");
      return false;
    }
    var data = {"name": nameController.text, "gender": gender.value == "女" ? "0" : "1", "birthday": birthday.toString()};
    add(data);
  }
}
