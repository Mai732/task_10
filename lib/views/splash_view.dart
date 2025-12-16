import 'package:flutter/material.dart';
import 'package:task10/screen_utlis.dart';
import 'package:task10/views/onboarding_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) {
            return OnboardingView();
          },
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    ScreenSize.initial(context); 
    
    return Scaffold(
      backgroundColor: const Color(0xffff3951),
      body: Column(
        children: [
          SizedBox(height: ScreenSize.height * 0.30), 
          Center(
            child: Image.asset(
              "assets/Group 30.png",
              width: ScreenSize.width / 2,
              height: ScreenSize.height / 5,
              fit: BoxFit.fill,
            ),
          ),
          SizedBox(height:8),
        Image.asset("assets/Travello.png",
         width: ScreenSize.width * 0.60,
        height: ScreenSize.height / 30,
        fit: BoxFit.fill,)
        ],
      ),
    );
  }
}