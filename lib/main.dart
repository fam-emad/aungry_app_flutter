import 'package:app_hungry2/core/utils/pref_helper.dart';
import 'package:app_hungry2/features/auth/view/login_view.dart';
import 'package:app_hungry2/features/auth/view/signup_view.dart';
import 'package:app_hungry2/features/home/view/home_view.dart';
import 'package:app_hungry2/root.dart';
import 'package:app_hungry2/splash.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
 

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
 await SystemChrome.setPreferredOrientations([
DeviceOrientation.portraitUp
 ]);
 
  runApp(const MyApp());
}
 
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        splashColor: Colors.transparent,
        scaffoldBackgroundColor: Colors.white
      ),
      home:Splashview(),
    );
  }
}


