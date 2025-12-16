import 'package:flutter/material.dart';
import 'package:task10/screen_utlis.dart';
import 'package:task10/views/last_page.dart';
import 'package:task10/views/sign_upview.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool obscurePassword = true;
  bool rememberMe = false;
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
              SizedBox(height: ScreenSize.height * 0.08),
              Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    "assets/undraw_adventure_map_hnin 2.png",
                    width: ScreenSize.width * 0.7,
                    height: ScreenSize.height * 0.25,
                    fit: BoxFit.contain,
                  ),

                  Positioned(
                    bottom: ScreenSize.height * 0.01,
                    child: Column(
                      children: [
                        Text(
                          "Welcome back",
                          style: TextStyle(
                            fontSize: ScreenSize.width / 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: ScreenSize.height * 0.005),
                        Text(
                          "Sign in to access your account",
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

              SizedBox(height: ScreenSize.height * 0.04),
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
                    helperText: "your mail",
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
                        value: rememberMe,
                        onChanged: (bool? value) {
                          setState(() {
                            rememberMe = value ?? false;
                          });
                        },
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                    SizedBox(width: ScreenSize.width * 0.02),
                    Text(
                      "Remember me ?",
                      style: TextStyle(
                        fontSize: ScreenSize.width / 24,
                        color: Colors.grey[700],
                      ),
                    ),
                    SizedBox(width: ScreenSize.width / 15),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "Forget Password ?",
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: ScreenSize.height * 0.15),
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
          MaterialPageRoute(builder: (context) => LastPage()),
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
),),
              SizedBox(height: ScreenSize.height * 0.02),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "New member ?",
                    style: TextStyle(
                      fontSize: ScreenSize.width / 24,
                      color: Colors.grey[700],
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => SignUpview()),
                      );
                    },
                    child: Text(
                      "Register",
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
