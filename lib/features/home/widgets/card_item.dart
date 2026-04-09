import 'package:app_hungry2/core/constants/app_colors.dart';
import 'package:app_hungry2/shared/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CardItem extends StatelessWidget {
  const CardItem({
    super.key,
    required this.image,
    required this.text,
    required this.desc,
    required this.rate, required this.price,
  });

  final String image, text, desc, rate,price;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  bottom: -30,
                  right: 0,
                  left: 0,
                  
                  child: Image.asset('assets/splash/shadw.png')),
                Center (child: Image.network(image,width: 120,)),
              ],
            ),
            Gap(25),
            customText(text: text, weight: FontWeight.bold),
            customText(text: desc),
             customText(text: price, weight: FontWeight.bold),
            //Spacer(),
            Row(
              children: [
                customText(text: '⭐ $rate'),
                Spacer(),
                Icon(CupertinoIcons.heart, color: AppColors.primaryColor),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
