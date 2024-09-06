import 'package:designer/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(18.w),
        child: Column(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 上部两个盒子
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // 第一个盒子
                    Container(
                      padding: EdgeInsets.only(
                        top: 22.h,
                        bottom: 16.h,
                        left: 19.w,
                        right: 18.w,
                      ),
                      width: 162.w,
                      height: 134.h,
                      decoration: BoxDecoration(
                        color: ColorUtil.fromHex('#F1E8D1'),
                        borderRadius: BorderRadius.circular(24.r),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Image(
                                width: 96.w,
                                height: 29.h,
                                image: const AssetImage(
                                    'asset/images/wuxingyuce.png'),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  '查五行测运势',
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: ColorUtil.fromHex('#0F8B7D'),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Align(
                                alignment: Alignment.center,
                                child: Image(
                                  width: 39.w,
                                  height: 38.h,
                                  image: const AssetImage(
                                      'asset/images/magic_circle_icon.png'),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 15.w), // 两个盒子之间的间距
                    // 第二个盒子
                    Container(
                      padding: EdgeInsets.only(
                        top: 22.w,
                        bottom: 16.w,
                        left: 19.w,
                        right: 18.w,
                      ),
                      width: 162.w,
                      height: 134.h,
                      decoration: BoxDecoration(
                        color: ColorUtil.fromHex('#F1E8D1'),
                        borderRadius: BorderRadius.circular(24.r),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Image(
                                width: 96.w,
                                height: 29.h,
                                image: const AssetImage(
                                    'asset/images/yunshitisheng.png'),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  '大力运势提升',
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: ColorUtil.fromHex('#0F8B7D'),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Align(
                                alignment: Alignment.center,
                                child: Image(
                                  width: 39.w,
                                  height: 38.h,
                                  image: const AssetImage(
                                      'asset/images/hand_icon.png'),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 17.h), // 间距
                // 输入框
                TextField(
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: ColorUtil.fromHex('#FFF5DD'),
                    hintText: '请输入姓名搜索',
                    hintStyle: TextStyle(
                      color: ColorUtil.fromHex('#7D8592'),
                      fontSize: 14.sp,
                    ),
                    prefixIcon:
                        Icon(Icons.search, color: ColorUtil.fromHex('DEB36E')),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.r),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16.sp),
                  ),
                  style: TextStyle(fontSize: 16.sp),
                ),
              ],
            ),
            const SizedBox(
              height: 15,
            ),
            Expanded(
                child: CustomScrollView(
              slivers: [
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (BuildContext context, int index) {
                      return Container(
                        width: 332.w,
                        height: 206.h,
                        margin: EdgeInsets.only(top: 15.h),
                        decoration: BoxDecoration(
                            color: ColorUtil.fromHex('#FFF5DD'),
                            borderRadius: BorderRadius.circular(20.r)),
                        child: Padding(
                          padding: const EdgeInsets.only(
                              top: 20, left: 15, right: 15, bottom: 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '姓名: Item $index',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Divider(),
                              Text(
                                '性别: 男/女',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                ),
                              ),
                              Text(
                                '生辰: YYYY-MM-DD',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                ),
                              ),
                              Text(
                                '测算时间: HH:MM',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                ),
                              ),
                              SizedBox(width: 11.h),
                              Container(
                                padding:
                                    EdgeInsets.symmetric(horizontal: 10.sp),
                                child: Align(
                                  alignment: Alignment.center,
                                  child: Stack(
                                    children: [
                                      Image(
                                          width: 273.w,
                                          height: 63.h,
                                          image: const AssetImage(
                                              'asset/images/btn_bg.png')),
                                      Positioned(
                                        top: 0,
                                        bottom: 0,
                                        left: 0,
                                        right: 0,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            TextButton(
                                              onPressed: () {},
                                              child: Text(
                                                '运势结果',
                                                style: TextStyle(
                                                  fontSize: 12.sp,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                            Image(
                                                width: 50.w,
                                                height: 50.h,
                                                image: const AssetImage(
                                                    'asset/images/btn_separator_bg.png')),
                                            SizedBox(width: 8.w),
                                            TextButton(
                                              onPressed: () {},
                                              child: Text(
                                                '五行结果',
                                                style: TextStyle(
                                                  fontSize: 12.sp,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ))
          ],
        ),
      ),
    );
  }
}
