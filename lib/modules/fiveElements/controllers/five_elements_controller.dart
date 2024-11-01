import 'package:flutter/material.dart';
import 'dart:async';
import 'package:designer/dtos/page.dart' as page_model;
import 'package:designer/dtos/page_param.dart';
import 'package:designer/models/soothsaying.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:designer/util/http_util.dart';
import 'package:get/get.dart';

class FiveElementsController extends GetxController {
  final TextEditingController searchVal = TextEditingController();
  final soothsayings = <Soothsaying>[].obs;
  final current = 1.obs;
  final hasMore = true.obs;

  @override
  void onReady() {
    super.onReady();
    getList(current.value);
  }

  Future getList(int current, {String? name = ""}) async {
    if (!hasMore.value) return;

    HttpUtil httpUtil = HttpUtil.getInstance();
    PageParam pageParam = name != ""
        ? PageParam.normal(current: current, data: {"name": name})
        : PageParam.normal(current: current);
    var response =
        await httpUtil.post('/customerSoothsaying/listPage', data: pageParam);
    if (response != null) {
      page_model.Page page = page_model.Page.fromJson(response);

      if (page.records!.isEmpty) {
        hasMore.value = false; // 没有更多数据
      } else {
        soothsayings.addAll(
            page.records!.map((item) => Soothsaying.fromJson(item)).toList());

        // 检查数据长度决定是否还有更多数据
        if (page.records!.length < page.size) {
          hasMore.value = false;
        }
        this.current.value++;
      }
    }
  }

  Future<void> refreshList({String? name = "", bool? isPull = false}) async {
    reset(isPull: isPull);
    await getList(current.value, name: name);
  }

  void reset({bool? isPull}) {
    soothsayings.clear();
    current.value = 1;
    hasMore.value = true;
    if(isPull == true) searchVal.clear(); // 下拉刷新时清空搜索值
  }

  goImproveLuckdetail([Soothsaying? soothsaying]) {
    Get.toNamed(Routes.improveLuck, arguments: soothsaying);
  }

  goSoothsayingdetail(Soothsaying soothsaying) {
    Get.toNamed(Routes.soothsayingDetail,
        arguments: {"soothsaying_id": soothsaying.id});
  }

  goSoothsaying() async {
    await Get.toNamed(Routes.soothsaying);
    refreshList();
  }
}
