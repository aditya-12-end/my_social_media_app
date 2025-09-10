import 'package:flutter/material.dart';

class MyElevatedButton extends StatelessWidget {
  final String text;
  final void Function()? onPressed;
  const MyElevatedButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Card(
        color: const Color.fromARGB(255, 122, 121, 121),
        child: Padding(
          padding: const EdgeInsets.only(
            top: 8.0,
            left: 100,
            right: 100,
            bottom: 8,
          ),
          child: Text(
            text,
            style: TextStyle(fontSize: 30, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
