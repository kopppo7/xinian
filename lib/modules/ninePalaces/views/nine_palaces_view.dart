import 'package:designer/modules/ninePalaces/controllers/nine_palaces_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NinePalacesView extends GetView<NinePalacesController> {
  const NinePalacesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('NinePalacesView')), body: SafeArea(child: Text('NinePalacesViewController')));
  }
}
