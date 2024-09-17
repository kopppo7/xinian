import 'dart:developer';

import 'package:designer/models/improve_luck.dart';
import 'package:designer/models/soothsaying.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:designer/util/http_util.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class ImproveLuckController extends GetxController {
  final luck = RxInt(-1);
  final soothsaying = const Soothsaying().obs;

  Future improveLuck() async {
    HttpUtil httpUtil = HttpUtil.getInstance();
    httpUtil.setAuthToken('Basic YnVlcnl1bl9wYzpidWVyeXVuX3Bj');

    var response = await httpUtil.request(
      '/customerSoothsaying/improveLuck',
      options: dio.Options(
        contentType: dio.Headers.formUrlEncodedContentType,
        method: 'post',
      ),
      data: {
        'soothsaying_id': '1',
        'luck': '0',
      },
    );
    if (response != null) {
      ImproveLuck improveLuck = ImproveLuck.fromJson(response);
      EasyLoading.showToast(improveLuck.bazi.toString());
    }
  }

  void customerSelection() async {
    Soothsaying? soothsaying = await Get.toNamed(Routes.customerSelection) as Soothsaying;
    this.soothsaying.value = soothsaying;
  }

  void checkLuck(int value) {
    luck.value = value;
  }
}
