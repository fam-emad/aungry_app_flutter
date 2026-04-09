import 'package:app_hungry2/core/constants/app_colors.dart';
import 'package:app_hungry2/core/netwok/api_error.dart';
import 'package:app_hungry2/features/auth/data/auth_repo.dart';
import 'package:app_hungry2/features/auth/view/login_view.dart';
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

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
    TextEditingController emailController = TextEditingController();
    TextEditingController nameController = TextEditingController();
    TextEditingController passController = TextEditingController();
    TextEditingController confirmPassController = TextEditingController();
    final GlobalKey<FormState> formkay = GlobalKey<FormState>();

   bool isLoading = false;
  AuthRepo authRepo = AuthRepo();
  Future<void> signup () async {
    if(formkay.currentState!.validate()) {
      try {
        setState(() => isLoading = true);
        final user = await authRepo.signup(nameController.text.trim(), emailController.text.trim(), passController.text.trim());
        if(user != null) {
          Navigator.push(context, MaterialPageRoute(builder: (c) => root()));
        }
        setState(() => isLoading = false);

      } catch (e) {
        setState(() => isLoading = false);
        String errMsg = 'Error in Register';
        if(e is ApiError) {
          errMsg = e.message;
        }
        ScaffoldMessenger.of(context).showSnackBar(customSnack(errMsg));
      }
    }
  }


  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        //backgroundColor: AppColors.primaryColor,
        body: Form(
          key: formkay,
          child: Column(
            children: [
              Gap(190),
              SvgPicture.asset(
                'assets/Logo/Hungry_.svg',
                color: AppColors.primaryColor,
              ),
              Gap(10),
              Center(
                child: customText(
                  text: 'Welcome to our Food App',
                  color: Colors.black,
                   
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
                    color: AppColors.primaryColor,
                  ),

                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Gap(30),
                        CustomTextfild(
                          
                          controller: nameController,
                          text: 'Name',
                          ispassword: false,
                        ),
                        Gap(15),
                        CustomTextfild(
                          controller: emailController,
                          text: 'Email address',
                          ispassword: false,
                        ),
                        Gap(15),
                        CustomTextfild(
                          controller: passController,
                          text: 'Password',
                          ispassword: true,
                        ),
                        // Gap(15),
                        // CustomTextfild(
                        //   controller: confirmPassController,
                        //   text: 'Confirm Password',
                        //   ispassword: true,
                        // ),
                        Gap(25),
                        isLoading ? CupertinoActivityIndicator(color: Colors.white,) :  
                         
                        CustomBtm(
                          text: 'Sign up',
                          onTap: () {
                            signup();
                            if (formkay.currentState!.validate()) {
                              print('object1');
                            }
                          },
                          
                        ),
                    
                      
                    
                         
                         Gap(20),
                        Row(
                          children: [
                            ///  Login
                            Expanded(
                              child:   CustomBtn(
                                color: Colors.white,
                               textColor: AppColors.primaryColor,
                                text: 'Login',
                                onTap: () {
                                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) {
                                    return loginView();
                                  }));
                                },
                              ),
                            ),
                            Gap(15),
                            /// Guest
                            Expanded(
                              child: CustomBtn(
                                color: Colors.white,
                                textColor: AppColors.primaryColor,
                                text: 'Guest',
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (c) {
                                      return root();
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Gap(50),
                 
                         customText(text: '@FamEmad2026', color: Colors.white, size: 12, weight: FontWeight.bold),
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
