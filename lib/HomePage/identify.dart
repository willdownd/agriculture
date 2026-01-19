import 'package:flutter/material.dart';

class Identify extends StatefulWidget {
  const Identify({super.key});

  @override
  State<Identify> createState() => _IdentifyState();
}

class _IdentifyState extends State<Identify> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(color: Colors.black),
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Stack(
          children: [
            Positioned(
              top: 24,
              left: 12,
              child: IconButton(onPressed: (){
                  Navigator.pop(context);
                }, icon: Icon(Icons.chevron_left_rounded, size: 40, color: Colors.white))
            ),
            Positioned(
              bottom: 60,
              left: 1/2*MediaQuery.of(context).size.width-60/2,
              child: Center(
                child: Container(
                decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(30)),
                height: 64,
                width: 64,
              ),
              )
            ),
            Positioned(
              bottom: 36,
              right: 24,
              child: Icon(Icons.photo_size_select_actual_rounded, size: 48, color: Colors.white),
            )
          ],
        )
      )
    );
  }
}