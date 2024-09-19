import 'package:designer/modules/root/controllers/root_controller.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RootView extends GetView<RootController> {
  const RootView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetRouterOutlet(
      initialRoute: Routes.login,
    );
  }
}
