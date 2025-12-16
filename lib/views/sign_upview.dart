import 'package:flutter/material.dart';
import 'package:task10/screen_utlis.dart';
import 'package:task10/views/login_view.dart';
import 'package:task10/views/verify_view.dart';
class SignUpview extends StatefulWidget {
  const SignUpview({super.key});

  @override
  State<SignUpview> createState() => _SignUpviewState();
}

class _SignUpviewState extends State<SignUpview> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController fullNameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  bool obscurePassword = true;
  bool agreeBox = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SizedBox(height: ScreenSize.height * 0.06),
              Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    "assets/undraw_adventure_map_hnin 2.png",
                    width: ScreenSize.width * 0.7,
                    height: ScreenSize.height * 0.22,
                    fit: BoxFit.contain,
                  ),

                  Positioned(
                    bottom: ScreenSize.height * 0.01,
                    child: Column(
                      children: [
                        Text(
                          "Get Started",
                          style: TextStyle(
                            fontSize: ScreenSize.width / 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: ScreenSize.height * 0.005),
                        Text(
                          "by creating a free account",
                          style: TextStyle(
                            fontSize: ScreenSize.width / 22,
                            fontWeight: FontWeight.normal,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenSize.height * 0.03),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenSize.width * 0.08,
                  vertical: ScreenSize.height * 0.01,
                ),
                child: TextFormField(
                  controller: fullNameController,
                  validator: (val) {
                    if (val!.isEmpty) {
                      return "Please enter your full name";
                    } else if (RegExp(r'[0-9]').hasMatch(val)) {
                      return "Full name should not contain numbers";
                    }
                    return null;
                  },
                  keyboardType: TextInputType.name,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: ScreenSize.width / 22,
                    color: Colors.black,
                  ),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        ScreenSize.width / 25,
                      ),
                    ),
                    hintText: "Full Name",
                    hintStyle: TextStyle(
                      fontSize: ScreenSize.width / 22,
                      color: Colors.grey,
                    ),

                    suffixIcon: Icon(Icons.person),

                    contentPadding: EdgeInsets.symmetric(
                      horizontal: ScreenSize.width * 0.04,
                      vertical: ScreenSize.height * 0.02,
                    ),
                  ),
                ),
              ),

              SizedBox(height: ScreenSize.height * 0.02),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenSize.width * 0.08,
                  vertical: ScreenSize.height * 0.01,
                ),
                child: TextFormField(
                  controller: emailController,
                  validator: (val) {
                    if (val!.isEmpty) {
                      return "Please enter your email";
                    } else if (!val.contains('@')) {
                      return "Invalid email";
                    }
                    return null;
                  },
                  keyboardType: TextInputType.emailAddress,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: ScreenSize.width / 22,
                    color: Colors.black,
                  ),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        ScreenSize.width / 25,
                      ),
                    ),
                    hintText: "Enter your email",
                    hintStyle: TextStyle(
                      fontSize: ScreenSize.width / 22,
                      color: Colors.grey,
                    ),
                    suffixIcon: Icon(Icons.email),

                    contentPadding: EdgeInsets.symmetric(
                      horizontal: ScreenSize.width * 0.04,
                      vertical: ScreenSize.height * 0.02,
                    ),
                  ),
                ),
              ),
              SizedBox(height: ScreenSize.height * 0.02),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenSize.width * 0.08,
                  vertical: ScreenSize.height * 0.01,
                ),
                child: TextFormField(
                  controller: phoneController,
                  validator: (val) {
                    if (val!.isEmpty) {
                      return "Please enter your phone number";
                    } else if (RegExp(r'[a-zA-Z]').hasMatch(val)) {
                      return "Phone number should not contain letters";
                    } else if (val.length < 10) {
                      return "Phone number must be at least 10 digits";
                    }
                    return null;
                  },
                  keyboardType: TextInputType.phone,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: ScreenSize.width / 22,
                    color: Colors.black,
                  ),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        ScreenSize.width / 25,
                      ),
                    ),
                    hintText: "Phone",
                    hintStyle: TextStyle(
                      fontSize: ScreenSize.width / 22,
                      color: Colors.grey,
                    ),

                    suffixIcon: Icon(Icons.phone_android),

                    contentPadding: EdgeInsets.symmetric(
                      horizontal: ScreenSize.width * 0.04,
                      vertical: ScreenSize.height * 0.02,
                    ),
                  ),
                ),
              ),
              SizedBox(height: ScreenSize.height * 0.02),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenSize.width * 0.08,
                  vertical: ScreenSize.height * 0.01,
                ),
                child: TextFormField(
                  controller: passwordController,
                  obscureText: obscurePassword,
                  validator: (val) {
                    if (val!.isEmpty) {
                      return "Please enter your password";
                    } else if (val.length < 6) {
                      return "Password must be at least 6 characters";
                    }
                    return null;
                  },
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: ScreenSize.width / 22,
                    color: Colors.black,
                  ),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        ScreenSize.width / 25,
                      ),
                    ),
                    hintText: "Password",
                    hintStyle: TextStyle(
                      fontSize: ScreenSize.width / 22,
                      color: Colors.grey,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          obscurePassword = !obscurePassword;
                        });
                      },
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: ScreenSize.width * 0.04,
                      vertical: ScreenSize.height * 0.02,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenSize.width * 0.08,
                  vertical: ScreenSize.height * 0.01,
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: ScreenSize.width * 0.06,
                      height: ScreenSize.height * 0.06,
                      child: Checkbox(
                        value: agreeBox,
                        onChanged: (bool? value) {
                          setState(() {
                            agreeBox = value ?? false;
                          });
                        },
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                    SizedBox(width: ScreenSize.width * 0.02),
                    Expanded(
                      child: Text(
                        "By checking the box you agree to our Terms and Conditions",
                        style: TextStyle(
                          fontSize: ScreenSize.width / 24,
                          color: Colors.grey[700],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: ScreenSize.height * 0.05),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenSize.width * 0.08,
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: ScreenSize.height * 0.06,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        Navigator.pushReplacement(context,
               MaterialPageRoute(builder: (context) => VerifyView()),
        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xffff3951),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          ScreenSize.width / 25,
                        ),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Next',
                          style: TextStyle(
                            fontSize: ScreenSize.width / 20,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: ScreenSize.width * 0.02),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: ScreenSize.height * 0.02),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already a member ?",
                    style: TextStyle(
                      fontSize: ScreenSize.width / 24,
                      color: Colors.grey[700],
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context)=>LoginView() ),
                      );
                    },
                    child: Text(
                      "Log in",
                      style: TextStyle(
                        fontSize: ScreenSize.width / 24,
                        color: Color(0xffff3951),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}