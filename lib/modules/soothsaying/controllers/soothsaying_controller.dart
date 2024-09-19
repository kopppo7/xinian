import 'package:designer/common/app_const.dart';
import 'package:designer/util/http_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SoothsayingController extends GetxController {
  final formKey = GlobalKey<FormState>();
  late String name;
  late String gender;
  late String birthday;
  // late DateTime birthday;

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
    hintText: AppConst.placeholder,
  );

  Future add(data) async {
    var response = await HttpUtil.getInstance().post(
      '/customerSoothsaying/add',
      data: data,
    );
    if (response != null) {
      Get.toNamed("/soothsaying/detail", arguments: data);
    }
  }

  submitForm() {
    if (formKey.currentState!.validate()) {
      formKey.currentState?.save();
      var data = {
        'customer_id': 1,
        "name": name,
        "gender": gender,
        "birthday": birthday
      };
      add(data);
    }
  }
}
