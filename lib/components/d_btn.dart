import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DBtn extends StatefulWidget {
  const DBtn({
    super.key,
    this.width,
    this.height,
    this.fontSize,
    this.isSingle = true,
    required this.fristText,
    this.secondText,
    this.onFristTap,
    this.onSecondTap,
  });

  final double? width;
  final double? height;
  final bool isSingle;
  final String fristText;
  final String? secondText;
  final GestureTapCallback? onFristTap;
  final GestureTapCallback? onSecondTap;
  final double? fontSize;

  @override
  State<DBtn> createState() => _DBtnState();
}

class _DBtnState extends State<DBtn> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width ?? 353.w, 
      height: widget.height ?? 81.h,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('asset/images/btn_bg.png'),
          fit: BoxFit.fill,
        ),
      ),
      child: widget.isSingle ? oneBtn() : twoBtn(),
    );
  }

  Widget oneBtn() {
    return GestureDetector(
      onTap: widget.onFristTap,
      child: Center(
        child: Text(
          widget.fristText,
          style: TextStyle(
            color: Colors.white,
            fontSize: 15.sp,
          ),
        ),
      ),
    );
  }

  Widget twoBtn() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 0, horizontal: 25.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            child: GestureDetector(
              onTap: widget.onFristTap,
              child: Center(
                child: Text(
                  widget.fristText,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: widget.fontSize ?? 15.sp
                  ),
                ),
              ),
            ),
          ),
          Image.asset('asset/images/btn_separator_bg.png'),
          Expanded(
            child: GestureDetector(
              onTap: widget.onSecondTap,
              child: Center(
                child: Text(
                  widget.secondText ?? '',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: widget.fontSize ?? 15.sp
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
