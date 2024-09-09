import 'package:designer/util/http_util.dart';
import 'package:dio/dio.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;

class DashboardController extends GetxController {
  Future login() async {
    HttpUtil httpUtil = HttpUtil.getInstance();
    httpUtil.setAuthToken('Basic YnVlcnl1bl9wYzpidWVyeXVuX3Bj');
    final formData = dio.FormData.fromMap({
      'admin': 'admin',
      'password': 'admin',
    });
    var response = await httpUtil.post(
      '/oauth/token?grant_type=password',
      data: formData,
    );
    // await Future.delayed(const Duration(seconds: 2));
    Fluttertoast.showToast(
      msg: "This is Center Short Toast",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.CENTER,
      timeInSecForIosWeb: 1,
      fontSize: 16.0,
    );
  }
}
