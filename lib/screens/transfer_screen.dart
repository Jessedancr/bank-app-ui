import 'package:bank_app_ui/screens/transfer_successfull_screen.dart';
import 'package:bank_app_ui/widgets/bank_app_button.dart';
import 'package:bank_app_ui/widgets/bank_app_text_field.dart';
import 'package:bank_app_ui/widgets/touchable_opacity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class TransferScreen extends StatefulWidget {
  const TransferScreen({super.key});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();

    // Listen for focus changes
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _focusNode.unfocus(),
      child: SafeArea(
        child: Scaffold(
          // * APPBAR
          appBar: AppBar(
            centerTitle: true,
            scrolledUnderElevation: 0.0,
            backgroundColor: Colors.white,
            title: Text(
              'Transfer',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0A1931),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: Icon(Icons.more_horiz),
              ),
            ],
          ),

          // * BODY
          body: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  Column(
                    children: [
                      CircleAvatar(
                        radius: 53,
                        backgroundImage: AssetImage('assets/my_image.jpeg'),
                      ),
                      SizedBox(height: 15),

                      // * Name
                      Text(
                        "Ikemefuna Jesse",
                        style: TextStyle(
                          fontSize: 20,
                          color: Color(0xFF0A1931),
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      // * Acct num
                      Text(
                        "A/C No - 7890 6754 6689 7753",
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 60),

                  // * Textfield
                  BankAppTextField(
                    focusNode: _focusNode,
                    keyboardType: TextInputType.number,
                    hintText: "Enter amount to transfer",
                    prefixIcon: Icon(Icons.credit_card),
                  ),
                  SizedBox(height: 22),

                  // * Button
                  TouchableOpacity(
                    onTap: () {
                      Get.to(
                        () => TransferSuccessfullScreen(),
                        transition: Transition.fadeIn,
                        duration: Duration(milliseconds: 400),
                      );
                    },
                    child: BankAppButton(buttonText: 'Send money'),
                  ),
                  SizedBox(height: 20),

                  // * Container to display acct balance
                  if (FocusScope.of(context).hasFocus)
                    AnimatedContainer(
                      duration: Duration(milliseconds: 500),
                      width: double.infinity,
                      padding: _isFocused ? EdgeInsets.all(10) : null,
                      height: _isFocused ? 70 : 0,
                      curve: Curves.easeInOut,
                      child: _isFocused
                          ? Row(
                              children: [
                                SvgPicture.asset(
                                  'assets/visa_card_icon.svg',
                                  color: Colors.black,
                                ),
                                SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '2342 ****',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black,
                                      ),
                                    ),

                                    Text(
                                      'Balance: £25,890.00',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            )
                          : null,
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
