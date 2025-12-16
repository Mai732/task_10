import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:task10/screen_utlis.dart';
import 'package:task10/views/login_view.dart';
import 'package:task10/widget/onboardingwidget.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  int currentIndex = 0;
  PageController pageController = PageController();

  

  @override
  Widget build(BuildContext context) {
    ScreenSize.initial(context); 
    
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: pageController, 
            onPageChanged: (index) {
              setState(() {
                currentIndex = index;
              });
              print(currentIndex);
            },
            children: [
              Onboardingwidget(
                title: 'Explore the\n world easily',
                subtitle: 'To your desire',
                image: 'assets/Group 32.png',
              ),
              Onboardingwidget(
                title: 'Reach the \nunkown spot',
                subtitle: 'To your destination',
                image: 'assets/Group 33.png',
              ),
              Onboardingwidget(
                title: 'Make connects\n with Travello',
                subtitle: 'To your dream trip',
                image: 'assets/Group 34.png',
              ),
            ],
          ),
          Positioned(
            bottom: ScreenSize.height / 20,
            right: ScreenSize.width / 20, 
            child: MaterialButton(
              minWidth: ScreenSize.width / 10,
              height: ScreenSize.height / 15,
              color: Colors.black,
              shape: CircleBorder(),
              onPressed: () {
                if (currentIndex == 2) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LoginView()),
                  );
                } else {
                  pageController.nextPage(
                    duration: Duration(milliseconds: 300), 
                    curve: Curves.easeIn,
                  );
                }
              },
              child: Icon(Icons.arrow_forward_ios_rounded, color: Colors.white),
            ),
          ),
          Positioned(
            bottom: ScreenSize.height / 10, 
            child: 
               SmoothPageIndicator(
                controller: pageController,
                count: 3,
                effect: ExpandingDotsEffect(
                  dotColor: Color(0xffff3951),
                  activeDotColor: Colors.black,
                ),
              ),
            ),
         
        ],
      ),
    );
  }
}