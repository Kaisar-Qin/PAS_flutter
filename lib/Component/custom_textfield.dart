import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  final TextEditingController txtcontroller;
  final String myhint;
  final bool isPassword;

  const CustomTextfield({
    super.key, 
    required this.txtcontroller, 
    required this.myhint,
    this.isPassword = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: txtcontroller,
      obscureText: isPassword,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        hint: Text(myhint),
      ),
    );
  }
}