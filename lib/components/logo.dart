import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LogoImg extends StatelessWidget {
  const LogoImg({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: EdgeInsets.zero,
        child: Image(width: 127.w, height: 125.h, image: const AssetImage('asset/images/logo.png')),
      ),
    );
  }
}
