import 'package:app_hungry2/core/constants/app_colors.dart';
import 'package:app_hungry2/features/auth/widgets/custom_btn.dart';
import 'package:app_hungry2/shared/custom_btm.dart' hide CustomBtm;
import 'package:app_hungry2/shared/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class OrderhistoryViews extends StatelessWidget {
  const OrderhistoryViews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 0, scrolledUnderElevation: 0,backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: ListView.builder(
          padding: const EdgeInsets.only(bottom: 120, top: 10),
          itemCount: 3,
          itemBuilder: (context, index) {
            return Card(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            // Positioned(
                            //   bottom: -5,
                            //   right: 0,
                            //   left: 0,
                            //   child: Image.asset('assets/splash/image 1.png'),
                            // ),
                            Center(
                              child:
                              Image.asset(
                                'assets/splash/image 1.png',
                                width: 90,
                                height: 90,
                              ),
                            ),
                          ],
                        ),
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              customText(
                                  text: 'Hamburger Hamburger',
                                  weight: FontWeight.bold,
                                  size: 14,
                              ),
                              customText(text: 'Qty : X3', size: 14,),
                              customText(text: 'Price : 20\$', size: 14),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Gap(20),
                     //CustomBtm(text: 'text', onTap: () {}),
                    CustomBtn(
                       // height: 45,
                        text: 'Order Again' ,
                        color: Colors.grey.shade400,
                        width: double.infinity,
                    ),
                  ],
                ),
              ),

            );
          },
        ),
      ),
    );
    
  }
}
