import 'package:designer/models/improve_luck.dart';
import 'package:designer/util/http_util.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class CustomerSelectionController extends GetxController {
  List<Map<String, String>> persons = [
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
    {
      'name': '张宇',
      'gender': '女',
      'birthday': '1987-4-1517时生',
      'creatTime': '2024-8-7',
    },
  ].obs;

  Future getList() async {
    HttpUtil httpUtil = HttpUtil.getInstance();
    httpUtil.setAuthToken('Basic YnVlcnl1bl9wYzpidWVyeXVuX3Bj');

    var response = await httpUtil.request('/customerSoothsaying/list',
        options: dio.Options(
          contentType: dio.Headers.formUrlEncodedContentType,
          method: 'post',
        ),
        data: {
          'current': '1',
          'size': '10',
        });

    if (response != null) {
      ImproveLuck list = ImproveLuck.fromJson(response);
      EasyLoading.showToast(list.bazi.toString());
    }
  }
}
