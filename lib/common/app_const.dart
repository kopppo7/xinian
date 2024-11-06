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
  static final pagePadding = EdgeInsets.all(20.w); // 页面 padding
  static final fillPagePadding = EdgeInsets.symmetric(horizontal: 40.w, vertical: 30.h); // 填写页面 padding
  static final hasMoreModeMargin = EdgeInsets.only(top: 20.h); // 加载更多提示 margin
  static final detailTitleMargin = EdgeInsets.only(top: 12.h, bottom: 9.h, left: 5.w); // 详情展示标题 margin
  static final fillFirstInputTitleMargin = EdgeInsets.only(top: 0.h, bottom: 12.h); // 填写页面第一个输入框 margin
  static final fillInputTitleMargin = EdgeInsets.only(top: 27.h, bottom: 12.h); // 填写页面输入框 margin
  static final detailInfoPadding = EdgeInsets.all(17.w); // 详情展示内容部分 padding
  static final confirmBtnWidth = 300.w; // 确定按钮宽高
  static final confirmBtnHeight = 60.h;
}
