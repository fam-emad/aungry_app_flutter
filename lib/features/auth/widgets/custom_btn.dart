import 'package:app_hungry2/core/constants/app_colors.dart';
import 'package:app_hungry2/shared/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CustomBtn extends StatelessWidget {
  const CustomBtn({
    super.key,
    this.onTap,
    required this.text,
    this.width,
    this.color,
    this.height,
    this.numradius, this.textColor, this.widget, this.gap,
  });
  final Function()? onTap;
  final String text;
  final double? width;
  final double? height;
    final double? gap;
  final double? numradius;
  final Color? color;
    final Color? textColor;
     final Widget? widget;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        width: width ?? 150,
        height: height ?? 50,
        decoration: BoxDecoration(
          color: color ?? AppColors.primaryColor,
          borderRadius: BorderRadius.circular(numradius ?? 15),
        ),
        // width: double.infinity,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            customText(
              text: text,
              weight: FontWeight.w900,
              color: textColor ??   Colors.white ,
              size: 15,
            ),
            Gap( gap??0.0),
            widget??SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
