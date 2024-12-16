import 'package:designer/common/app_const.dart';
import 'package:flutter/material.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

class Info extends StatelessWidget {
  final String? title;
  final bool? showBtn;
  final String content;
  final String? btnTxt;
  final VoidCallback? btnClick;
  final Widget? prefixIcon;

  const Info({this.title, this.showBtn = false, super.key, required this.content, this.btnClick, this.btnTxt, this.prefixIcon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      alignment: Alignment.topLeft,
      child: Column(children: [
        Container(
          width: 1.sw,
          margin: title == null ? null : AppConst.detailTitleMargin,
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            if (title != null) Text(title!, style: TextStyle(color: ColorUtil.fromHex('#DEB36E'), fontSize: 14.sp)),
            Visibility(
              visible: showBtn ?? false,
              child: GestureDetector(
                onTap: btnClick,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 0, horizontal: 16.w),
                  height: 28.h,
                  decoration: BoxDecoration(color: ColorUtil.fromHex('#DEB36E'), borderRadius: BorderRadius.circular(14)),
                  child: Center(
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center, // 垂直居中
                        children: [
                          if (prefixIcon != null) prefixIcon!,
                          if (prefixIcon != null) SizedBox(width: 7.w),
                          Text(btnTxt ?? "", style: TextStyle(color: Colors.white, fontSize: 14.sp)),
                        ]),
                  ),
                ),
              ),
            ),
          ]),
        ),
        Container(
          width: 1.sw,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(13.r), color: const Color(0xFFF1E8D1)),
          padding: AppConst.detailInfoPadding,
          child: Markdown(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            data: content,
            styleSheet: MarkdownStyleSheet(
              p: TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp),
            ),
          ),
        )
      ]),
    );
  }
}
