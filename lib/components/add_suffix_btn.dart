import 'package:designer/components/separator.dart';
import 'package:flutter/material.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddSuffixBtn extends StatelessWidget {
  final String text;
  final GestureTapCallback onTap;
  final double? width;
  const AddSuffixBtn({
    super.key,
    this.width,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: width ?? 80.w,
        child: Container(
          color: Colors.transparent,
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(width: 1.w, height: 28.h, color: ColorUtil.fromHex('#D8CEB4')),
                Separator.sizedBox16w,
                Text(text),
                Separator.sizedBox8w,
                Icon(Icons.add_circle_outline, color: ColorUtil.fromHex('#B3840B'), size: 20)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
