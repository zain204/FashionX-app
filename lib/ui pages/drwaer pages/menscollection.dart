import 'package:flutter/material.dart';

class Menscollection extends StatelessWidget {
  const Menscollection({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Container(
            height: 150,
            width: 320,
            decoration: BoxDecoration(
              color: Colors.amber,
              image: DecorationImage(image: AssetImage(""))
            ),
          )
        ],
      ),
    );
  }
}