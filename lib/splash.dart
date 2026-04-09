import 'package:app_hungry2/core/constants/app_colors.dart';
import 'package:app_hungry2/features/auth/data/auth_repo.dart';
import 'package:app_hungry2/features/auth/view/login_view.dart';
import 'package:app_hungry2/features/auth/view/signup_view.dart';
import 'package:app_hungry2/root.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class Splashview extends StatefulWidget {
  const Splashview({super.key});

  @override
  State<Splashview> createState() => _SplashviewState();
}

class _SplashviewState extends State<Splashview>
    with SingleTickerProviderStateMixin {
  double _opacity = 0.0;

  AuthRepo authRepo = AuthRepo();

  Future<void> _checkLogin() async {
    try {
      final user = await authRepo.autoLogin();
      if (!mounted) return;
      if (authRepo.isGuest) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (c) => root()),
        );
      } else if (user != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (c) => root()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (c) => loginView()),
        );
      }
    } catch (e) {
      debugPrint('Auto login failed: $e');
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const loginView()),
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    Future.delayed(
      const Duration(milliseconds: 200),
      () => setState(() => _opacity = 1.0),
    );
    Future.delayed(const Duration(seconds: 1), _checkLogin);
  }

  //  @override
  // void initState() {
  //   super.initState();
  //   Future.delayed(
  //     const Duration(milliseconds: 200),
  //     () => setState(() => _opacity = 1.0),
  //   );
  //   Future.delayed(const Duration(seconds: 2),  ()=> Navigator.pushReplacement(context, MaterialPageRoute(builder: (c)=>SignupView())));
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      // backgroundColor: Colors.green.withOpacity(0.1).withAlpha(1),
      body: Center(
        child: AnimatedOpacity(
          duration: const Duration(seconds: 1),
          opacity: _opacity,
          curve: Curves.easeInOut,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const Gap(280),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.8, end: 1.5),
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeOutBack,
                builder: (context, scale, child) =>
                    Transform.scale(scale: scale, child: child),
                child: SvgPicture.asset('assets/Logo/Hungry_.svg'),
              ),

              const Spacer(),

              TweenAnimationBuilder<double>(
                tween: Tween(begin: 40, end: 0),
                duration: const Duration(milliseconds: 900),
                curve: Curves.easeOutCubic,
                builder: (context, value, child) =>
                    Transform.translate(offset: Offset(0, value), child: child),
                child: Image.asset('assets/splash/image 1.png'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
