import 'package:flutter/material.dart';

class Page3 extends StatelessWidget {
  const Page3({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xffe0f7fa),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(30.0),
          child: Text(
            "Promit fell asleep while coding...so the code on this page is basically written in his dream 😴💤.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xff004d40),
            ),
          ),
        ),
      ),
    );
  }
}
