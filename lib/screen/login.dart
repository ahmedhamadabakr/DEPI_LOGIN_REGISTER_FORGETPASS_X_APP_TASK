import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:x/widgets/button.dart';
import 'package:x/widgets/userInput.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return  SingleChildScrollView(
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
                        'sign in to X',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      ButtonClick(
                        title: "sign in with google",
                        icon: FaIcon(
                          FontAwesomeIcons.google,
                          color: const Color.fromARGB(255, 0, 157, 255),
                          size: 20,
                        ),
                        backgroundColor: Colors.white,
                        textcolor: Colors.black,
                      ),
                      ButtonClick(
                        title: "sign in with apple",
                        icon: FaIcon(
                          FontAwesomeIcons.apple,
                          color: Colors.black,
                          size: 20,
                        ),
                        backgroundColor: Colors.white,
                        textcolor: Colors.black,
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        child: Text(
                          "or",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                      UserInput(
                        hintText: 'Enter your username or email',
                      ),
                      SizedBox(height: 20),
                      ButtonClick(
                        title: 'Next',
                        backgroundColor: Colors.white,
                        textcolor: Colors.black,
                      ),
                      SizedBox(height: 30),
                  
                      ButtonClick(
                        title: 'Forget password?',
                        backgroundColor: Colors.black,
                        textcolor: Colors.white,
                        borderColor: Colors.white,
                      ),
                      SizedBox(height: 60),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const Text(
                            "Don't have an account?",
                            style: TextStyle(color: Colors.grey),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text(
                              "Sign up",
                              style: TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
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