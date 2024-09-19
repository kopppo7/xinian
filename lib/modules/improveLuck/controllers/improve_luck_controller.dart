import 'dart:convert';
import 'package:designer/models/soothsaying.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class ImproveLuckController extends GetxController {
  final luck = RxInt(-1);
  final soothsaying = const Soothsaying().obs;

  @override
  void onReady() {
    super.onReady();
    if (Get.arguments != null) {
      soothsaying.value = Get.arguments;
    }
  }

  void customerSelection() async {
    var soothsaying = await Get.toNamed(Routes.customerSelection);
    if (soothsaying != null) {
      this.soothsaying.value = soothsaying as Soothsaying;
    }
  }

  void checkLuck(int value) {
    luck.value = value;
  }

  void submitForm() {
    if (luck.value != -1 && soothsaying.value.name != null) {
      Map<String, dynamic> userMap = jsonDecode(jsonEncode(soothsaying));
      var data = {"soothsaying_id": userMap['id'], "luck": luck.value};
      Get.toNamed("/improveLuck/detail", arguments: data);
    } else {
      EasyLoading.showToast("请选择提运内容");
    }
  }
}
