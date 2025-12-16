import 'package:flutter/material.dart';
import 'package:task10/screen_utlis.dart';
import'package:task10/views/last_page.dart';

class VerifyView extends StatefulWidget {
  const VerifyView({super.key});

  @override
  State<VerifyView> createState() => _VerifyViewState();
}

class _VerifyViewState extends State<VerifyView> {
 
  final List<TextEditingController> _controllers = List.generate(6, (index) => TextEditingController());

  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());

  @override
  void initState() {
    super.initState();
  
    for (int i = 0; i < _controllers.length; i++) {
      _controllers[i].addListener(() {
        if (_controllers[i].text.length == 1 && i < _controllers.length - 1) {
          FocusScope.of(context).requestFocus(_focusNodes[i + 1]);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(
          top: ScreenSize.width / 3,
          left: ScreenSize.width / 20,
          right: ScreenSize.width / 20,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Almost there",
              style: TextStyle(
                fontSize: ScreenSize.width / 15,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: ScreenSize.width / 30),
            Text(
              "Please enter the 6-digit code sent to your \n email contact.uiuxexperts@gmail.com for verification.",
              style: TextStyle(
                fontSize: ScreenSize.width / 30,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: ScreenSize.width / 10),
            
           
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(6, (index) {
                return SizedBox(
                  width: ScreenSize.width / 8,
                  height: ScreenSize.width / 8,
                  child: TextField(
                    controller: _controllers[index],
                    focusNode: _focusNodes[index],
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    maxLength: 1,
                    decoration: InputDecoration(
                      counterText: "",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey[400]!),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.blue, width: 2),
                      ),
                    ),
                    style: TextStyle(
                      fontSize: ScreenSize.width / 20,
                      fontWeight: FontWeight.bold,
                    ),
                    onChanged: (value) {
                      if (value.isNotEmpty && !RegExp(r'^[0-9]$').hasMatch(value)) {
                        _controllers[index].text = '';
                        return;
                      }
                      
                      if (value.length == 1 && index < 5) {
                        FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
                      }
                    },
                  ),
                );
              }),
            ),
            
            SizedBox(height: ScreenSize.width / 10),
          
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  String verificationCode = _controllers.map((controller) => controller.text).join();
                  print("Verification Code: $verificationCode");
                  
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => LastPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: ScreenSize.width / 25),
                  backgroundColor: Color(0xffff3951),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  "Verify",
                  style: TextStyle(
                    fontSize: ScreenSize.width / 25,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}