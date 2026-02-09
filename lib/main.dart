import 'package:flutter/material.dart';
import 'package:x/screen/forgetpass.dart';
import 'package:x/screen/login.dart';
import 'package:x/screen/signup.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: Center(
            child: Image(
              image: AssetImage('assets/images/logo.png'),
              height: 30,
              fit: BoxFit.contain,
            ),
          ),
        ),
        body: Forgetpass(),
      ),
    );
  }
}
