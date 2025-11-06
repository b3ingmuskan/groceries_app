import 'package:flutter/material.dart';

class ImagesF extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Flutter'), backgroundColor: Colors.redAccent),
      body: Center(
        child: Container(
          width: 300,
          height: 300,
          child: Image.asset('assets/images/box5_image.jpg'),
        ),
      ),
    );
  }
}
