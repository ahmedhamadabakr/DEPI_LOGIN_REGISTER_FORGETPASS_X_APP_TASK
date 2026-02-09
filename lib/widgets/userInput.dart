import 'package:flutter/material.dart';

class UserInput extends StatelessWidget {
  const UserInput({super.key, required this.hintText});

  final String hintText;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: TextField(
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.white54),
          filled: true,
          fillColor: Colors.black,
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.white54),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.white, width: 2.1),
          ),
        ),
      ),
    );
  }
}
