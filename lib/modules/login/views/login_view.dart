import 'package:designer/modules/login/controllers/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          SizedBox(height: 90.h),
          Image.asset(
            'asset/images/btn_bg.png',
            width: 100.w,
            height: 33.h,
          ), 
          SizedBox(height: 10.h),
          Image.asset(
            'asset/images/btn_separator_bg.png',
            width: 127.w,
            height: 125.h,
          ), 
          SizedBox(height: 60.h),
          Container(
            width: 295.w,
            padding: EdgeInsets.all(13.w),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "用户名",
                style: TextStyle(
                  color: ColorUtil.fromHex('#FFF5DD'),
                ),
              ),
            ),
          ),
          Container(
            width: 295.w,
            height: 48.h,
            decoration: BoxDecoration(
              color: ColorUtil.fromHex('#FFF5DD'),
              borderRadius: BorderRadius.circular(24.r),
            ),
            child: TextField(
              obscureText: true,
              decoration: InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 10.w),
                hintText: '请输入',
              ),
            ),
          ),
          SizedBox(height: 27.h),
          Container(
            width: 295,
            padding: EdgeInsets.all(13.w),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "密码",
                style: TextStyle(
                  color: ColorUtil.fromHex('#FFF5DD'),
                ),
              ),
            ),
          ),
          Container(
            width: 295.w,
            height: 48.h,
            decoration: BoxDecoration(
              color: ColorUtil.fromHex('#FFF5DD'),
              borderRadius: BorderRadius.circular(24),
            ),
            child: TextField(
              obscureText: true,
              decoration: InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 10.w),
                hintText: '请输入',
              ),
            ),
          ),
          SizedBox(height: 131.h),
          Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(
                'asset/images/btn_bg.png',
              ),
              Text(
                '登录',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
