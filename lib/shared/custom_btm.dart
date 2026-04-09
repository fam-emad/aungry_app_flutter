import 'package:app_hungry2/core/constants/app_colors.dart';
import 'package:app_hungry2/shared/custom_text.dart';
import 'package:flutter/material.dart';

class CustomBtm extends StatelessWidget {
  const CustomBtm({super.key, required this.text, this.onTap,   this.ccolor, this.colorfont});
 final String text;
 final Function()? onTap;
     final Color ? ccolor;
     final Color ? colorfont;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),

        decoration: BoxDecoration(
          color:ccolor?? Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(child: customText(text: text, weight: FontWeight.bold,color:colorfont??Colors.black ,)),
      ),
    );
  }
}
