import 'package:app_hungry2/core/constants/app_colors.dart';
import 'package:app_hungry2/shared/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SpicySlider extends StatefulWidget {
  const SpicySlider({super.key, required this.value, required this.onChanged, required this.img});
   final double value;
   final ValueChanged <double> onChanged;
   final String img;

  @override
  State<SpicySlider> createState() => _SpicySliderState();
}

class _SpicySliderState extends State<SpicySlider> {
  @override
  Widget build(BuildContext context) {
    return  Row(
              children: [
               
           Image.network(widget.img,width: 190,), Spacer(),
                Column(
                  children: [
                    customText(
                      text:
                          'Customize Your Burger\n to Your Tastes. Ultimate \nExperience',
                    ),
                   
                   
                    Slider(
                      
                      min: 0.3,
                      max: 1,
                      value:  widget.value,
                     onChanged: widget.onChanged,
                         inactiveColor: Colors.grey.shade300, 
                         activeColor: AppColors.primaryColor,


                     ),
                    Row(
                      children: [
                        customText(text: '🥶'),
                        Gap(100),
                        customText(text: '🌶️'),
                      ],
                    )
                 
                  ],
                ),
              ],
            );
  }
}