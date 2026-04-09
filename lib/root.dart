import 'package:app_hungry2/core/constants/app_colors.dart';
import 'package:app_hungry2/features/auth/view/profile_view.dart';
import 'package:app_hungry2/features/cart/views/cart_views.dart';
import 'package:app_hungry2/features/home/view/home_view.dart';
import 'package:app_hungry2/features/orderHistory/views/orderhistory_views.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class root extends StatefulWidget {
    root({super.key});

  @override
  State<root> createState() => _rootState();
}

class _rootState extends State<root> {
    late List<Widget> screnns;
    int current =0;
  //  late PageController controller;


    @override
    void initState(){
       screnns=[
        HomeView(),
        CartViews(),
        OrderhistoryViews(),
        ProfileView(),

    ];
      //  controller=PageController(initialPage:current );
        super.initState();
    }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: IndexedStack(
          index: current,
          children: screnns,
        ),
        bottomNavigationBar: Container(
            margin: EdgeInsets.all(0),
            decoration: BoxDecoration(
              color:  AppColors.primaryColor,
              borderRadius: BorderRadius.circular(20)
            ),


          child: BottomNavigationBar(
            elevation: 0,
            backgroundColor:Colors.transparent,
            type: BottomNavigationBarType.fixed,
              selectedItemColor: Colors.white,
              unselectedItemColor: Colors.grey.shade500.withOpacity(0.7),
              currentIndex: current,
                 onTap: (index) {
                  setState(() {
                     current=index;
                   });
                //   controller.jumpToPage(current);
                 },
            items: [
            BottomNavigationBarItem(icon: Icon(CupertinoIcons.home),
            label: 'Home',
            ),
             BottomNavigationBarItem(icon: Icon(CupertinoIcons.cart),
            label: 'Cart',
            ),
             BottomNavigationBarItem(icon: Icon(Icons.local_restaurant_sharp),
            label: 'history',
            ),
             BottomNavigationBarItem(icon: Icon(CupertinoIcons.profile_circled),
            label: 'Profile',
            ),
          ],),
        ),


    );
  }
}