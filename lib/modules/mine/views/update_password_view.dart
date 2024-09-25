import 'package:designer/modules/mine/controllers/update_password_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UpdatePasswordView extends GetView<UpdatePasswordController> {
  const UpdatePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Text('UpdatePasswordController'),
    );
  }
}
