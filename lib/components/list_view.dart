import 'package:designer/components/separator.dart';
import 'package:designer/models/soothsaying.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListItemView extends StatefulWidget {
  const ListItemView(
      {super.key,
      required this.controls,
      this.margin,
      this.soothsaying});

  
  final Soothsaying? soothsaying;
  final Widget controls;
  final EdgeInsets? margin;

  @override
  State<ListItemView> createState() => _ListItemViewState();
}

class _ListItemViewState extends State<ListItemView> {
  @override
  Widget build(BuildContext context) {
    return Container(
        width: 332.w,
        margin: widget.margin,
        decoration: BoxDecoration(
            color: ColorUtil.fromHex('#FFF5DD'),
            borderRadius: BorderRadius.circular(20.r)),
        child: Padding(
            padding: EdgeInsets.only(
                top: 22.h, left: 16.w, right: 16.w, bottom: 8.h),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                '姓名: ${widget.soothsaying?.name}',
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Divider(
                color: ColorUtil.fromHex('#FFD8CEB4'),
              ),
              Text(
                '性别: ${widget.soothsaying?.gender == '1' ? '男' : '女'}',
                style: TextStyle(
                  fontSize: 14.sp,
                ),
              ),
              Text(
                '生辰: ${widget.soothsaying?.birthday}',
                style: TextStyle(
                  fontSize: 14.sp,
                ),
              ),
              Text(
                '测算时间: ${widget.soothsaying?.createTime}',
                style: TextStyle(
                  fontSize: 14.sp,
                ),
              ),
              Separator.sizedBox12,
              widget.controls
            ])));
  }
}
