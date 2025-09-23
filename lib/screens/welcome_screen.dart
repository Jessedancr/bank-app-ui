import 'package:bank_app_ui/screens/login_screen.dart';
import 'package:bank_app_ui/widgets/bank_app_button.dart';
import 'package:bank_app_ui/widgets/google_button.dart';
import 'package:bank_app_ui/widgets/touchable_opacity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 43.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset('assets/welcome_screen_illustration.svg'),
              SizedBox(height: 65),

              Text(
                'Bank on-the-go\nwith our app',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0A1931),
                ),
              ),
              SizedBox(height: 20),

              Text(
                "Manage your finances anytime, anywhere with our online banking app.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Color(0xFF666666)),
              ),
              SizedBox(height: 35),

              // * Create acct button
              Column(
                children: [
                  TouchableOpacity(
                    onTap: () {},
                    child: BankAppButton(buttonText: 'Create an account'),
                  ),
                  SizedBox(height: 15),

                  // * Sign up with google
                  TouchableOpacity(onTap: () {}, child: GoogleButton()),
                  SizedBox(height: 25),
                  TouchableOpacity(
                    onTap: () => Get.to(
                      () => LoginScreen(),
                      transition: Transition.fadeIn,
                      duration: Duration(milliseconds: 400),
                    ),
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Already a member? ',
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF666666),
                            ),
                          ),
                          TextSpan(
                            text: 'Sign in',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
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
