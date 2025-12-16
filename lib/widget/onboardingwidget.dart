import 'package:flutter/material.dart';
import 'package:task10/screen_utlis.dart';

class Onboardingwidget extends StatelessWidget {
  const Onboardingwidget({super.key, required this.title, required this.subtitle, required this.image});
  final String title;
  final String subtitle;
  final String image;
  
  @override
  Widget build(BuildContext context) {
    ScreenSize.initial(context); // Don't forget to initialize!
    
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          SizedBox(height: ScreenSize.height / 10),
          Image.asset(image,
          ),
          SizedBox(height: ScreenSize.height / 6),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(ScreenSize.width / 20),
              height: ScreenSize.height,
              width: ScreenSize.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(ScreenSize.width / 15),
                  topRight: Radius.circular(ScreenSize.width / 15),
                ),
                color: Colors.white,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, 
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.left, 
                    style: TextStyle(
                      fontSize: ScreenSize.width / 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: ScreenSize.height / 40),
                  Text(
                    subtitle,
                    textAlign: TextAlign.left, 
                    style: TextStyle(
                      fontSize: ScreenSize.width / 20,
                      color: Colors.grey,
                    ),
                  ),
                ],
              )
            ),
          ),
        ],
      ),
    );
  }
}