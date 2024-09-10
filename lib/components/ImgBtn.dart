import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ImgBtn extends StatelessWidget {
  final double width;
  final double height;
  final String text;
  final VoidCallback? onPressed;
  const ImgBtn({
    required this.width, 
    required this.height, 
    required this.text,
    this.onPressed,
    super.key, 
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image(
            width: width,
            height: height,
            image: const AssetImage('asset/images/btn_bg.png')),
        Positioned(
          top: 0,
          bottom: 0,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                onPressed: onPressed ?? () {},
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 15.sp,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
