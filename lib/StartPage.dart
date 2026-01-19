import 'package:flutter/material.dart';

import 'login/loginpage.dart';
class StartPage extends StatefulWidget {
  const StartPage({super.key});

  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> {
  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 3),(){
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context)=>LoginPage()),
      );
    });
    return Scaffold(
      body: Center(
        child: Image.asset("assets/start.jpg"),
      ),
    );
  }
}
