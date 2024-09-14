import 'package:designer/components/separator.dart';
import 'package:designer/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../components/top_box.dart';
import 'package:tdesign_flutter/tdesign_flutter.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(18.w),
        child: Column(
          children: [
            Separator.sizedBox18,
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // 第一个盒子
                    TopBox(
                      imgUrl: 'asset/images/wuxingyuce.png',
                      subTitle: '查五行测运势',
                      iconUrl: 'asset/images/magic_circle_icon.png',
                      onTap: () {
                        Get.toNamed('/soothsaying');
                      },
                    ),
                    SizedBox(width: 15.w), // 两个盒子之间的间距
                    // 第二个盒子
                    TopBox(
                      imgUrl: 'asset/images/yunshitisheng.png',
                      subTitle: '大力运势提升',
                      iconUrl: 'asset/images/hand_icon.png',
                      onTap: () {
                        Get.toNamed('/improveLuck');
                      },
                    ),
                  ],
                ),
                SizedBox(height: 17.h), // 间距
                // 输入框
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: ColorUtil.fromHex('#FFF5DD'),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: ColorUtil.fromHex('#FFF5DD'),
                      hintText: '请输入姓名搜索',
                      hintStyle: TextStyle(
                        color: ColorUtil.fromHex('#7D8592'),
                        fontSize: 14.sp,
                      ),
                      prefixIcon: Icon(Icons.search, color: ColorUtil.fromHex('DEB36E'), size: 30),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.r),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16.sp),
                    ),
                    style: TextStyle(fontSize: 16.sp),
                  ),
                ),
              ],
            ),
            Separator.sizedBox18,
            Expanded(
              child: Obx(
                () => RefreshIndicator(
                  onRefresh: controller.refreshList,
                  child: ListView.builder(
                    itemCount: controller.soothsayingDetails.length,
                    itemBuilder: (context, index) {
                      return Container(
                        width: 332.w,
                        margin: index == 0 ? EdgeInsets.only(top: 0.h) : EdgeInsets.only(top: 15.h),
                        decoration: BoxDecoration(color: ColorUtil.fromHex('#FFF5DD'), borderRadius: BorderRadius.circular(20.r)),
                        child: Padding(
                          padding: EdgeInsets.only(top: 22.h, left: 16.w, right: 16.w, bottom: 8.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '姓名: ${controller.soothsayingDetails[index].name}',
                                style: TextStyle(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Divider(
                                color: ColorUtil.fromHex('#FFD8CEB4'),
                              ),
                              Text(
                                '性别: ${controller.soothsayingDetails[index].gender == '1' ? '男' : '女'}',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                ),
                              ),
                              Text(
                                '生辰: ${controller.soothsayingDetails[index].birthday}',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                ),
                              ),
                              Text(
                                '测算时间: ${controller.soothsayingDetails[index].createTime}',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                ),
                              ),
                              Separator.sizedBox4,
                              Center(
                                child: Container(
                                  width: 273.w,
                                  height: 63.h,
                                  decoration: const BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage('asset/images/btn_bg.png'),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      TextButton(
                                          onPressed: controller.goSoothsayingdetail,
                                          child: Text("运势结果",
                                              style: TextStyle(
                                                fontSize: 12.sp,
                                                color: Colors.white,
                                              ))),
                                      Image(width: 50.w, height: 50.h, image: const AssetImage('asset/images/btn_separator_bg.png')),
                                      TextButton(
                                          onPressed: controller.goImproveLuckdetail,
                                          child: Text("五行结果",
                                              style: TextStyle(
                                                fontSize: 12.sp,
                                                color: Colors.white,
                                              ))),
                                    ],
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    TextButton(
                                        onPressed:
                                            controller.goSoothsayingdetail,
                                        child: Text("运势结果",
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              color: Colors.white,
                                            ))),
                                    Image(
                                        width: 50.w,
                                        height: 50.h,
                                        image: const AssetImage(
                                            'asset/images/btn_separator_bg.png')),
                                    TextButton(
                                        onPressed:
                                            controller.goImproveLuckdetail,
                                        child: Text("五行结果",
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              color: Colors.white,
                                            ))),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  }, childCount: controller.list.length + 1),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildRefresh(BuildContext context) {
  return EasyRefresh(
    // 下拉样式
    header: TDRefreshHeader(),
    child: Column(
      children: [
        Container(
          height: 171,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: TDTheme.of(context).grayColor1,
              borderRadius: BorderRadius.all(
                  Radius.circular(TDTheme.of(context).radiusLarge))),
          margin: const EdgeInsets.only(left: 16, right: 16),
          child: TDText(
            PlatformUtil.isWeb ? 'Web暂不支持下拉，请下载安装apk体验' : '拖拽该区域演示 顶部下拉刷新',
            font: TDTheme.of(context).fontBodyLarge,
            textColor: TDTheme.of(context).fontGyColor4,
          ),
        ),
        Container(
          height: 70,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: TDTheme.of(context).grayColor1,
              borderRadius: BorderRadius.all(
                  Radius.circular(TDTheme.of(context).radiusLarge))),
          margin: const EdgeInsets.only(top: 16, left: 16, right: 16),
          child: TDText(
            '下拉刷新次数：',
            font: TDTheme.of(context).fontBodyLarge,
            textColor: TDTheme.of(context).fontGyColor4,
          ),
        ),
      ],
    ),
    // 下拉刷新回调
    onRefresh: () async {
      await Future.delayed(const Duration(seconds: 2), () {
        // setState(() {
        //   count++;
        // });
      });
    },
  );
}
