import 'package:bank_app_ui/screens/bank_app.dart';
import 'package:bank_app_ui/widgets/bank_app_button.dart';
import 'package:bank_app_ui/widgets/touchable_opacity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class TransferSuccessfullScreen extends StatelessWidget {
  const TransferSuccessfullScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 12),
          child: Column(
            children: [
              // * Money sent icon + success message
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset('assets/money_sent_icon.svg'),
                    SizedBox(height: 17),
                    Text(
                      '£20,000 has been\nsent to Ikemefuna Jesse',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),

              Column(
                children: [
                  Text(
                    'View Receipt',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 20),

                  TouchableOpacity(
                    onTap: () => Get.offAll(() => BankApp()),
                    child: BankAppButton(buttonText: 'Close'),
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
