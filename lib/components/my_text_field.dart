import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final bool obscureText;
  final String text;
  final TextEditingController textController;
  const MyTextField({
    super.key,
    required this.obscureText,
    required this.text,
    required this.textController,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: textController,
      obscureText: obscureText,
      style: TextStyle(fontSize: 18, color: Colors.white),
      decoration: InputDecoration(
        focusColor: Color.fromARGB(197, 33, 32, 32),

        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.all(Radius.elliptical(20, 20)),
        ),
        hintText: text,
        hintStyle: TextStyle(color: Colors.white),
        filled: true,
        fillColor: Color.fromARGB(197, 33, 32, 32),
      ),
    );
  }
}
