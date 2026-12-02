import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget{
  final TextEditingController txtController;
  final String myHint;
  final bool obscureText;

  const CustomTextfield({
    super.key,
    required this.txtController,
    required this.myHint,
    this.obscureText = false,
    });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: txtController,
      obscureText: obscureText,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        hint: Text(myHint)
      ),
    );
  }
}