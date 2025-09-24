import 'package:flutter/material.dart';

class BankAppTextField extends StatelessWidget {
  final String hintText;
  final Widget prefixIcon;
  final TextInputType? keyboardType;
  final FocusNode? focusNode;

  const BankAppTextField({
    super.key,
    required this.hintText,
    required this.prefixIcon,
    this.keyboardType = TextInputType.text,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      focusNode: focusNode,
      keyboardType: keyboardType,
      onTapOutside: (event) {},
      decoration: InputDecoration(
        hintText: hintText,
        fillColor: Colors.grey[400],
        prefixIcon: prefixIcon,
        filled: true,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.white, width: 1.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade600, width: 2.0),
        ),
      ),
    );
  }
}
