import 'dart:io';

import 'package:designer/components/d_btn.dart';
import 'package:designer/modules/ninePalaces/controllers/house_type_test_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

class HouseTypeTestView extends GetView<HouseTypeTestController> {
  const HouseTypeTestView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('居家九宫解惑')),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: 80.h,
            horizontal: 22.w,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Obx(() => imageView()),
              DBtn(
                fristText: '选择户型图',
                onFristTap: () {
                  ImagePicker().pickImage(source: ImageSource.gallery).then((value) {
                    if (value != null) {
                      _cropImage(value.path);
                    }
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget imageView() {
    if (controller.resizeImage.value.isNotEmpty) {
      return Stack(
        children: [
          Image.file(
            File(controller.resizeImage.value),
          ),
          Image.asset('asset/images/house_type_nine_palaces.png'),
        ],
      );
    } else {
      return Container(
        height: 331.h,
        width: 331.w,
      );
    }
  }

  Future<void> _cropImage(String path) async {
    if (path.isNotEmpty) {
      final croppedFile = await ImageCropper().cropImage(
        sourcePath: path,
        compressFormat: ImageCompressFormat.jpg,
        compressQuality: 100,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: '调整大小',
            toolbarColor: Colors.deepOrange,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.square,
            lockAspectRatio: true,
            aspectRatioPresets: [
              CropAspectRatioPresetCustom(),
            ],
          ),
          IOSUiSettings(
            title: '调整大小',
            aspectRatioPresets: [
              CropAspectRatioPresetCustom(),
            ],
          ),
        ],
      );
      if (croppedFile != null) {
        controller.resizeImage.value = croppedFile.path;
      }
    }
  }
}

class CropAspectRatioPresetCustom implements CropAspectRatioPresetData {
  @override
  (int, int)? get data => (1, 1);

  @override
  String get name => '正方形';
}
