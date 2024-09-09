import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LogoImg extends StatelessWidget {
  const LogoImg({super.key});

  @override
  Widget build(BuildContext context) {
    return const Align(
      alignment: Alignment.topCenter,
      child: Padding(
        // padding: EdgeInsets.only(top: 0.0, bottom: 0.0),
        padding: EdgeInsets.zero,
        child: Image(
          width: 127.0,
          height: 125.0,
          image: AssetImage('asset/images/logo.png'),
        ),
      ),
    );
  }
}
