import 'dart:math';

import 'package:flutter/material.dart';
import 'package:x/widgets/button.dart';
import 'package:x/widgets/userInput.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 50),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'sign up to X',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Text(
                      "Create an account to get started",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),

                  UserInput(hintText: 'Enter your email'),
                  SizedBox(height: 20),
                  UserInput(hintText: 'Enter your username'),
                  SizedBox(height: 20),
                  UserInput(hintText: 'Enter your password'),
                  SizedBox(height: 20),
                  UserInput(hintText: 'Confirm your password'),
                  SizedBox(height: 20),
                  ButtonClick(title: "submit", backgroundColor: Colors.white, textcolor: Colors.black, icon: null),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
