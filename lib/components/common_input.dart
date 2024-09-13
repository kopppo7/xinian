import 'package:flutter/material.dart';
import 'package:designer/util/color_util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommonInput extends StatelessWidget {
  final String hintText;
  final bool readOnly;
  final VoidCallback? onTap;
  final TextEditingController? textEditingController;
  const CommonInput({required this.hintText, this.readOnly = false, this.onTap, super.key, this.textEditingController});

  @override
  Widget build(BuildContext context) {
    var customBorder = OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: const BorderSide(style: BorderStyle.none));

    return Material(
      color: Colors.transparent,
      child: GestureDetector(
        onTap: onTap ?? () {},
        child: TextField(
        readOnly: readOnly,
        decoration: InputDecoration(
          border: customBorder,
          enabledBorder: customBorder,
          focusedBorder: customBorder,
          focusedErrorBorder: customBorder,
          errorBorder: customBorder,
          filled: true,
          fillColor: ColorUtil.fromHex('#FFF5DD'),
          hintText: hintText,
          hintStyle: TextStyle(
            color: ColorUtil.fromHex('#7D8592'),
            fontSize: 14.sp,
          ),
          prefixIcon: Icon(Icons.search, color: ColorUtil.fromHex('DEB36E')),
          contentPadding: EdgeInsets.symmetric(horizontal: 16.sp),
        ),
        style: TextStyle(fontSize: 16.sp),
        controller: textEditingController,
      ),
      )
    );
  }
}
