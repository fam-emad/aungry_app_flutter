import 'package:app_hungry2/core/constants/app_colors.dart';
import 'package:app_hungry2/shared/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class UserHeader extends StatelessWidget {
  const UserHeader({super.key, required this.image, required this.text});
 final String image, text;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(30),
            SvgPicture.asset(
              'assets/Logo/Hungry_.svg',
              color: AppColors.primaryColor,
              height: 35,
            ),
            customText(
              text: text,
              size: 16,
              weight: FontWeight.w500,
              color: Colors.grey.shade500,
            ),
          ],
        ),

        Spacer(),
        // CircleAvatar(
        //   radius: 32,
        //   backgroundImage: Image.network(image),
        //   //child: Icon(CupertinoIcons.person, color: Colors.white),
        //   backgroundColor: AppColors.primaryColor,
        // ),
        CircleAvatar(
  radius: 32,
  backgroundColor: AppColors.primaryColor,
  // 1. استخدم backgroundImage عشان الصورة تتقص دايرة صح
  // 2. استخدم المنطق ده عشان تتجنب الكراش
  backgroundImage: (image != null && image!.startsWith('http'))
      ? NetworkImage(image!) // لو فيه رابط حقيقي ابدأ التحميل
      : const AssetImage('assets/Logo/Hungry_.svg') as ImageProvider, // لو مفيش حط صورة افتراضية
)
      ],
    );
  }
}
