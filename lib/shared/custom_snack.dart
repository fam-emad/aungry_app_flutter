import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'custom_text.dart';

SnackBar customSnack(errorMsg) {

 return SnackBar(
   padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
   margin: const EdgeInsets.only(bottom: 30, right: 20, left: 20),
   elevation: 10,
   behavior: SnackBarBehavior.floating,
   backgroundColor: Colors.red.shade900,
   content: FittedBox(
     child: Row(
       children: [
         const Icon(CupertinoIcons.info, color: Colors.white),
         Gap(14),
         customText(
           text: errorMsg,
           color: Colors.white,
           size: 5,
           weight: FontWeight.w600,
         ),
       ],
     ),
   ),
 );
}