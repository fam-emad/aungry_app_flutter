import 'package:app_hungry2/core/constants/app_colors.dart';
import 'package:app_hungry2/core/netwok/api_error.dart';
import 'package:app_hungry2/features/auth/data/auth_repo.dart';
import 'package:app_hungry2/features/auth/view/signup_view.dart';
import 'package:app_hungry2/features/auth/widgets/custom_btn.dart';
import 'package:app_hungry2/root.dart';
import 'package:app_hungry2/shared/custom_btm.dart';
import 'package:app_hungry2/shared/custom_snack.dart';
import 'package:app_hungry2/shared/custom_text.dart';
import 'package:app_hungry2/shared/custom_textfild.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class loginView extends StatefulWidget {
  const loginView({super.key});

  @override
  State<loginView> createState() => _loginViewState();
}

class _loginViewState extends State<loginView> {
  @override
    final formKey = GlobalKey<FormState>();
  final emailCcontrollar = TextEditingController(text: 'Sonic3@gmail.com');
  final passCcontrollar = TextEditingController(text: '123456789');
  bool isLoading = false;
  final authRepo = AuthRepo();

       

  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;
    setState(() => isLoading = true);

    try {
      final user = await authRepo.login(
        emailCcontrollar.text.trim(),
        passCcontrollar.text.trim(),
        );
      if (user != null) Navigator.push(context, MaterialPageRoute(builder: (_) =>  root()));
     } catch (e) {
       ScaffoldMessenger.of(context).showSnackBar(
           customSnack(e is ApiError ? e.message : 'Unhandled login error'),
       );
    } finally {
      setState(() => isLoading = false);
    }
  }



    //final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: Form(
          key: formKey,
          child: Column(
            children: [
              Gap(190),
              SvgPicture.asset('assets/Logo/Hungry_.svg', color: Colors.white),
              Gap(10),
              Center(
                child: customText(
                  text: "Welcome Back, Discover The Fast Food",
                  color: Colors.white,
                  weight: FontWeight.w500,
                  size: 13,
                ),
              ),
              Gap(120),

              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(30),
                      topLeft: Radius.circular(30),
                    ),
                    color: Colors.white,
                  ),

                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Gap(15),
                        CustomTextfild(
                           txtcolor: Colors.black,
                          ccolor: Colors.black,
                          controller: emailCcontrollar,
                          text: 'Email Address',
                          ispassword: false,
                        ),
                        Gap(20),
                        CustomTextfild(
                          txtcolor: Colors.black,
                          ccolor: Colors.black,
                          controller: passCcontrollar,
                          text: 'Password',
                          ispassword: true,
                        ),
                        Gap(30),
                        isLoading
                          ? CupertinoActivityIndicator(color:AppColors.primaryColor)
                        :CustomBtm(
                          ccolor: AppColors.primaryColor,
                          colorfont: Colors.white,
                                    
                          text: ' Login ',
                          onTap: () {
                            login();
                            if (formKey.currentState!.validate()) {
                              print('object1');
                            }
                          },
                        ),
                        Gap(15),
                        CustomBtm(
                          ccolor: AppColors.primaryColor,
                          text: '  Create Account',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (c) {
                                  return SignupView();
                                },
                              ),
                            );
                          },
                          colorfont: Colors.white,
                        ),
                        Gap(15),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (c) {
                                  return root();
                                },
                              ),
                            );
                          },
                          child: customText(
                            text: 'Continue as a guest ?',
                            color: AppColors.primaryColor,
                            size: 13,
                            weight: FontWeight.bold,
                          ),
                        ),
                        Gap(200),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
