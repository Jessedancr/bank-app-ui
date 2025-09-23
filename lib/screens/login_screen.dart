import 'package:bank_app_ui/screens/bank_app.dart';
import 'package:bank_app_ui/widgets/bank_app_button.dart';
import 'package:bank_app_ui/widgets/bank_app_text_field.dart';
import 'package:bank_app_ui/widgets/google_button.dart';
import 'package:bank_app_ui/widgets/touchable_opacity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            shadowColor: Colors.white,
            backgroundColor: Colors.white,
          ),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                // mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // * App logo
                  SvgPicture.asset('assets/app_logo.svg', color: Colors.black),
                  SizedBox(height: 30),
                  Text(
                    'Login to your\naccount',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 30),

                  // * Username textfield
                  BankAppTextField(
                    hintText: 'Username',
                    prefixIcon: Icon(Icons.person_2_rounded),
                  ),
                  SizedBox(height: 20),

                  // * Password textfield
                  BankAppTextField(
                    hintText: 'Password',
                    prefixIcon: Icon(Icons.lock),
                  ),
                  SizedBox(height: 10),

                  // * Forgot password
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'Forgot password',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),

                  // * Login button
                  TouchableOpacity(
                    onTap: () => Get.to(
                      () => BankApp(),
                      transition: Transition.fadeIn,
                      duration: Duration(milliseconds: 400),
                    ),
                    child: BankAppButton(buttonText: 'Login'),
                  ),
                  SizedBox(height: 20),

                  TouchableOpacity(
                    onTap: () {},
                    child: GoogleButton(buttonText: 'Login with Google'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
