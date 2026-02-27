import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:teccod_task/core/colors.dart';
import 'package:teccod_task/core/route/routes_path.dart';
import 'package:teccod_task/core/styles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final Animation<double> animation;
  late final AnimationController animationController;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      duration: const Duration(milliseconds: 650),
      vsync: this,
    );
    animation =
        Tween<double>(begin: 0, end: 1).animate(
          CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
        )..addListener(() {
          setState(() {});
        });
    animationController.forward();
    Future.delayed(const Duration(seconds: 2), () {
      GoRouter.of(context).push(RoutesPath.main);
    });
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primaryColor, AppColors.secondaryColor],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Align(
          alignment: Alignment(0, -1 + animation.value),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Welcome to the app TECCOD Team :)',
              style: Styles.welcomeText,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
