import 'package:app_hungry2/core/constants/app_colors.dart';
import 'package:app_hungry2/features/auth/widgets/custom_btn.dart';
import 'package:app_hungry2/shared/custom_btm.dart';
import 'package:app_hungry2/shared/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CartItem extends StatelessWidget {
  const CartItem({super.key,

   required this.image,
    required this.text, 
    required this.desc, 
    this.onAdd,
     this.onMin,
      this.onRemove,
       required this.number, required this.isLoading, required this.price
       });
final String image , text , desc,price;
  final Function() ? onAdd;
  final Function() ? onMin;
  final Function() ? onRemove;
  final int number;
  final bool isLoading;
  @override
  Widget build(BuildContext context) {
    return  Card(
             color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0,vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                        
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                           Image.network(image,width: 100,),
                            customText(text: text),
                             customText(text: desc),
                              customText(text: price),
                                      
                        ],
                        
                      ),
                    ),
                        
                    Column(
                      
                      children: [
                        Row(
                          children: [
                             GestureDetector(
                              onTap: onAdd,
                              child: CircleAvatar(
                                backgroundColor: AppColors.primaryColor,
                                child: Icon(CupertinoIcons.add,color: Colors.white,),
                              ),
                            ),
                             Gap(20),
                            customText(text: number.toString(),weight: FontWeight.bold,size: 16,),
                                Gap(20),
                            GestureDetector(
                              onTap: onMin,
                              child: CircleAvatar(
                                backgroundColor: AppColors.primaryColor,
                                child: Icon(CupertinoIcons.minus,color: Colors.white,),
                              ),
                            )

                          ],
                        ),
                        Gap(20),
                        isLoading? CupertinoActivityIndicator(color: AppColors.primaryColor,):
                        CustomBtn(text: 'Remove',onTap: onRemove,width: 125,height: 37,)
                      ],
                     ),
                  ],
                ),
              ),
            );
  }
}