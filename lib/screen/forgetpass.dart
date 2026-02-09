import 'package:flutter/material.dart';
import 'package:x/widgets/button.dart';
import 'package:x/widgets/userInput.dart';

class Forgetpass extends StatefulWidget {
  Forgetpass({super.key});

  @override
  State<Forgetpass> createState() => _ForgetpassState();
}

class _ForgetpassState extends State<Forgetpass> {
  bool isSuccess = false;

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
                    'forgot password',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Text(
                      "Enter your email to reset your password",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                  UserInput(hintText: 'Enter your email'),
                  SizedBox(height: 20),
                  ButtonClick(
                    title: "submit",
                    backgroundColor: Colors.white,
                    textcolor: Colors.black,
                    icon: null,
                    onPressed: () {
                      setState(() {
                        isSuccess = true;
                      });

                      if (true) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Password reset link sent to your email',
                            ),
                          ),
                        );
                      }
                    },
                  ),
                  isSuccess
                      ? Column(
                          children: [
                            Text(
                              'enter your otp to reset your password',
                              style: TextStyle(
                                color: Colors.green,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(height: 20),
                            UserInput(hintText: 'Enter your otp'),
                            SizedBox(height: 20),
                            ButtonClick(
                              title: "verify",
                              backgroundColor: Colors.white,
                              textcolor: Colors.black,
                              icon: null,
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'OTP verified, you can now reset your password',
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        )
                      : Text(
                          'enter your email to reset your password',
                          style: TextStyle(color: Colors.white54, fontSize: 16),
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
