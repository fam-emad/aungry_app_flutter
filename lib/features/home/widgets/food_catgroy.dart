import 'package:app_hungry2/core/constants/app_colors.dart';
import 'package:app_hungry2/shared/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class FoodCatgroy extends StatefulWidget {
  const FoodCatgroy({super.key});

  @override
  State<FoodCatgroy> createState() => _FoodCatgroyState();
}

class _FoodCatgroyState extends State<FoodCatgroy> {
 
  
  List category = ['All', 'Combo', 'Sliders', 'Classic', 'Hot'];
  int selected = 0;

 
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(category.length, (index) {
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selected = index;
                              });
                            },
                            child: Container(
                              margin: EdgeInsets.only(right: 8),
                              decoration: BoxDecoration(
                                color: selected == index
                                    ? AppColors.primaryColor
                                    : Color(0xffF3F4F6),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: 27,
                                vertical: 15,
                              ),
                              child: customText(
                                text: category[index],
                                weight: FontWeight.w500,
                                color: selected == index
                                    ? Colors.white
                                    : Colors.grey.shade700,
                              ),
                            ),
                          );
                        }),
                      ),
                    );
  }
}