import 'package:designer/modules/ninePalaces/controllers/nine_palaces_controller.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NinePalacesView extends GetView<NinePalacesController> {
  const NinePalacesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('居家九宫解惑')),
      body: SafeArea(
        child: Column(
          children: [
            TextButton(
              onPressed: () => Get.toNamed(Routes.houseTypeTest),
              child: const Text('居家九宫'),
            ),
          ],
        ),
      ),
    );
  }
}
