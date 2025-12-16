import 'package:flutter/material.dart';
import 'package:task10/screen_utlis.dart';

class LastPage extends StatelessWidget {
  const LastPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(
          top: ScreenSize.width / 3, 
          left: ScreenSize.width / 20, 
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, 
          children: [
            Text(
              "Welcome To Home",
              style: TextStyle(
                fontSize: ScreenSize.width / 15,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: ScreenSize.width / 15),
            Image.asset(
              "assets/Group 35.png", 
              width: ScreenSize.width / 1.5, 
              height: ScreenSize.height / 3, 
              fit: BoxFit.contain, 
            ),
          ],
        ),
      ),
    );
  }
}