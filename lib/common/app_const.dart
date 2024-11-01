import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

abstract class AppConst {
  // 连接超时时间
  static const connectTimeout = 60000;
  // 接收超时时间
  static const receiveTimeout = 60000;
  // 发送超时时间
  static const sendTimeout = 60000;
  // 发送超时时间
  static const loadingText = '加载中...';

  static const placeholder = '请输入...';

  // 路由
  static const fiveElements = '/fiveElements';
  static const ninePalaces = '/ninePalaces';
  static const overallPlan = '/overallPlan';
  static const mine = '/mine';

  // 缓存key
  static const token = 'token';
  static const agent = 'agent';

  // 间距
  static final pagePadding = EdgeInsets.all(20.w);
  static final fillPagePadding = EdgeInsets.symmetric(horizontal: 40.w, vertical: 30.h);
  static final hasMoreModeMargin = EdgeInsets.only(top: 20.h);
  static final detailTitleMargin = EdgeInsets.only(top: 12.h, bottom: 9.h, left: 5.w);
  static final fillFirstInputTitleMargin = EdgeInsets.only(top: 0.h, bottom: 12.h);
  static final fillInputTitleMargin = EdgeInsets.only(top: 27.h, bottom: 12.h);
  static final detailInfoPadding = EdgeInsets.all(17.w);
}
