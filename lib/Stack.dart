import 'package:flutter/material.dart';

class StackWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Flutter'), backgroundColor: Colors.redAccent),
      body: SafeArea(
        child: Container(
          child: Stack(
            children: [
              Container(width: 500, height: 500, color: Colors.grey),
              Container(width: 350, height: 350, color: Colors.red),
              Container(width: 250, height: 250, color: Colors.pink),
              Positioned(top: 10, left: 20, child: Text('Top Left')),
            ],
          ),
        ),
      ),
    );
  }
}
