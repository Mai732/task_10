import 'package:flutter/material.dart';
import 'package:task10/screen_utlis.dart';
import 'package:task10/views/splash_view.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    ScreenSize.initial(context);
    return MaterialApp(
      home:SplashView()
    );
  }
}
