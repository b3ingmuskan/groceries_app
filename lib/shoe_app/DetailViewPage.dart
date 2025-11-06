import 'package:flutter/material.dart';

class Detailviewpage extends StatelessWidget {
  Detailviewpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      backgroundColor: Colors.grey.shade100,
      body: Column(
        children: [
          Container(
            child: Image.asset(
              'assets/images/black.jpeg',
              height: 400,
              width: 450,
            ),
          ),
          Container(
            child: Image.asset(
              'assets/images/sneakers1.jpeg',
              height: 390,
              width: 450,
            ),
          ),
        ],
      ),
    );
  }
}
