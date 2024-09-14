import 'package:designer/models/soothsaying.dart';
import 'package:designer/util/http_util.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SoothsayingController extends GetxController {
  final formKey = GlobalKey<FormState>();
  late String name;
  late String gender;
  late DateTime birthday;

  static final customBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(24),
      borderSide: const BorderSide(style: BorderStyle.none));

  var inputStyle = InputDecoration(
    border: customBorder,
    enabledBorder: customBorder,
    focusedBorder: customBorder,
    focusedErrorBorder: customBorder,
    errorBorder: customBorder,
    filled: true,
    fillColor: ColorUtil.fromHex('#FFF5DD'),
    hintStyle: TextStyle(
      color: ColorUtil.fromHex('#7D8592'),
      fontSize: 14.sp,
    ),
    contentPadding: EdgeInsets.symmetric(horizontal: 16.sp),
  );

  start() {
    if (formKey.currentState!.validate()) {
      formKey.currentState?.save();
      print("提交");
    }
  }

  Future add() async {
    HttpUtil httpUtil = HttpUtil.getInstance();
    httpUtil.setAuthToken('Basic YnVlcnl1bl9wYzpidWVyeXVuX3Bj');

    final formData = dio.FormData.fromMap({
      'customer_id': '1',
      'name': 'admin',
      'birthday': '1999-1-1',
      'gender': '0',
    });

    var response = await httpUtil.request(
      '/customerSoothsaying/add',
      options: dio.Options(
        contentType: dio.Headers.formUrlEncodedContentType,
        method: 'post',
      ),
      data: formData,
    );
    if (response != null) {
      Soothsaying soothsayingResult = Soothsaying.fromJson(response);
      EasyLoading.showToast(soothsayingResult.birthday.toString());
    }
  }
}
